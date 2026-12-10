import 'dart:convert';
import 'dart:typed_data';

import 'package:b_platform_mobile/core/api/api_client.dart';
import 'package:b_platform_mobile/core/api/api_exception.dart';
import 'package:b_platform_mobile/core/config/app_config.dart';
import 'package:b_platform_mobile/core/storage/token_storage.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

class _MemoryTokens implements TokenStorage {
  _MemoryTokens([this.token]);

  String? token;

  @override
  Future<void> clear() async => token = null;

  @override
  Future<String?> read() async => token;

  @override
  Future<void> write(String value) async => token = value;
}

/// Records the last request and answers with a fixed status and body.
class _FakeAdapter implements HttpClientAdapter {
  _FakeAdapter(this.status, this.body);

  final int status;
  final Object body;
  RequestOptions? last;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    last = options;
    return ResponseBody.fromString(
      jsonEncode(body),
      status,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

void main() {
  final config = AppConfig.parse(
    apiUrl: 'http://10.0.2.2:3000',
    siteUrl: 'http://10.0.2.2:3000',
  );

  ({
    ApiClient client,
    _FakeAdapter adapter,
    _MemoryTokens tokens,
    List<int> signOuts,
  })
  setup(int status, Object body, {String? token}) {
    final tokens = _MemoryTokens(token);
    final signOuts = <int>[];
    final dio = buildDio(
      config: config,
      tokens: tokens,
      languageCode: () => 'hy',
      onUnauthorized: () async {
        await tokens.clear();
        signOuts.add(1);
      },
    );
    final adapter = _FakeAdapter(status, body);
    dio.httpClientAdapter = adapter;
    return (
      client: ApiClient(dio),
      adapter: adapter,
      tokens: tokens,
      signOuts: signOuts,
    );
  }

  test('sends language, API version and bearer token', () async {
    final s = setup(200, {'ok': true}, token: 'secret');
    final json = await s.client.getJson(
      'meta',
      query: {'q': '', 'type': 'company'},
    );

    final request = s.adapter.last!;
    expect(json['ok'], true);
    expect(
      request.uri.toString(),
      'http://10.0.2.2:3000/api/mobile/v1/meta?type=company',
    );
    expect(request.headers['Accept-Language'], 'hy');
    expect(request.headers['X-Api-Version'], '1');
    expect(request.headers['Authorization'], 'Bearer secret');
  });

  test('omits Authorization when signed out', () async {
    final s = setup(200, {'ok': true});
    await s.client.getJson('meta');
    expect(s.adapter.last!.headers.containsKey('Authorization'), isFalse);
  });

  test('maps the error body to ApiException', () async {
    final s = setup(404, {
      'error': {'code': 'not_found', 'message': 'No such company'},
    });
    await expectLater(
      s.client.getJson('companies/1'),
      throwsA(
        isA<ApiException>()
            .having((e) => e.kind, 'kind', ApiErrorKind.notFound)
            .having((e) => e.code, 'code', 'not_found')
            .having((e) => e.statusCode, 'status', 404),
      ),
    );
  });

  test('maps validation field errors', () async {
    final s = setup(422, {
      'error': {
        'code': 'validation',
        'message': 'Invalid',
        'fields': {'email': 'Invalid email'},
      },
    });
    await expectLater(
      s.client.getJson('x'),
      throwsA(
        isA<ApiException>().having((e) => e.fieldErrors, 'fields', {
          'email': 'Invalid email',
        }),
      ),
    );
  });

  test('401 clears the token and signals sign-out', () async {
    final s = setup(401, {
      'error': {'code': 'unauthorized', 'message': 'Expired'},
    }, token: 'secret');
    await expectLater(
      s.client.getJson('me'),
      throwsA(
        isA<ApiException>().having(
          (e) => e.kind,
          'kind',
          ApiErrorKind.unauthorized,
        ),
      ),
    );
    expect(s.tokens.token, isNull);
    expect(s.signOuts, [1]);
  });

  test('5xx without a body maps to server error', () async {
    final s = setup(503, {'unexpected': true});
    await expectLater(
      s.client.getJson('x'),
      throwsA(
        isA<ApiException>().having((e) => e.kind, 'kind', ApiErrorKind.server),
      ),
    );
  });
}
