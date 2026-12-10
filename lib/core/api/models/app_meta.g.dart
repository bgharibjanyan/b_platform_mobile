// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_meta.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AppMeta _$AppMetaFromJson(Map<String, dynamic> json) => _AppMeta(
  minSupportedAppVersion: json['minSupportedAppVersion'] as String,
  latestAppVersion: json['latestAppVersion'] as String,
  locales:
      (json['locales'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  contentLocales:
      (json['contentLocales'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const <String>[],
);

Map<String, dynamic> _$AppMetaToJson(_AppMeta instance) => <String, dynamic>{
  'minSupportedAppVersion': instance.minSupportedAppVersion,
  'latestAppVersion': instance.latestAppVersion,
  'locales': instance.locales,
  'contentLocales': instance.contentLocales,
};
