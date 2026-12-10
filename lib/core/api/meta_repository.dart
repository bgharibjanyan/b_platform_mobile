import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'api_client.dart';
import 'models/app_meta.dart';

class MetaRepository {
  MetaRepository(this._client);

  final ApiClient _client;

  Future<AppMeta> fetch() async =>
      AppMeta.fromJson(await _client.getJson('meta/'));
}

final metaRepositoryProvider = Provider<MetaRepository>(
  (ref) => MetaRepository(ref.watch(apiClientProvider)),
);
