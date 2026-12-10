import 'package:freezed_annotation/freezed_annotation.dart';

part 'app_meta.freezed.dart';
part 'app_meta.g.dart';

/// Response of `GET /meta`.
@freezed
abstract class AppMeta with _$AppMeta {
  const factory AppMeta({
    required String minSupportedAppVersion,
    required String latestAppVersion,
    @Default(<String>[]) List<String> locales,
    @Default(<String>[]) List<String> contentLocales,
  }) = _AppMeta;

  const AppMeta._();

  factory AppMeta.fromJson(Map<String, Object?> json) =>
      _$AppMetaFromJson(json);

  /// True when [appVersion] (`major.minor.patch`) is below the minimum.
  bool requiresUpdate(String appVersion) =>
      compareVersions(appVersion, minSupportedAppVersion) < 0;
}

/// Compares dotted numeric versions; missing or invalid parts count as 0.
int compareVersions(String a, String b) {
  List<int> parts(String v) =>
      v.split('+').first.split('.').map((p) => int.tryParse(p) ?? 0).toList();
  final left = parts(a);
  final right = parts(b);
  final length = left.length > right.length ? left.length : right.length;
  for (var i = 0; i < length; i++) {
    final l = i < left.length ? left[i] : 0;
    final r = i < right.length ? right[i] : 0;
    if (l != r) return l.compareTo(r);
  }
  return 0;
}
