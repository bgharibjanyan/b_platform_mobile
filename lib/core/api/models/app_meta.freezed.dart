// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'app_meta.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AppMeta {

 String get minSupportedAppVersion; String get latestAppVersion; List<String> get locales; List<String> get contentLocales;
/// Create a copy of AppMeta
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppMetaCopyWith<AppMeta> get copyWith => _$AppMetaCopyWithImpl<AppMeta>(this as AppMeta, _$identity);

  /// Serializes this AppMeta to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AppMeta;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppMeta&&(identical(other.minSupportedAppVersion, _this.minSupportedAppVersion) || other.minSupportedAppVersion == _this.minSupportedAppVersion)&&(identical(other.latestAppVersion, _this.latestAppVersion) || other.latestAppVersion == _this.latestAppVersion)&&const DeepCollectionEquality().equals(other.locales, _this.locales)&&const DeepCollectionEquality().equals(other.contentLocales, _this.contentLocales));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AppMeta;
  return Object.hash(runtimeType,_this.minSupportedAppVersion,_this.latestAppVersion,const DeepCollectionEquality().hash(_this.locales),const DeepCollectionEquality().hash(_this.contentLocales));
}

@override
String toString() {
  final _this = this as AppMeta;
  return 'AppMeta(minSupportedAppVersion: ${_this.minSupportedAppVersion}, latestAppVersion: ${_this.latestAppVersion}, locales: ${_this.locales}, contentLocales: ${_this.contentLocales})';
}


}

/// @nodoc
abstract mixin class $AppMetaCopyWith<$Res>  {
  factory $AppMetaCopyWith(AppMeta value, $Res Function(AppMeta) _then) = _$AppMetaCopyWithImpl;
@useResult
$Res call({
 String minSupportedAppVersion, String latestAppVersion, List<String> locales, List<String> contentLocales
});




}
/// @nodoc
class _$AppMetaCopyWithImpl<$Res>
    implements $AppMetaCopyWith<$Res> {
  _$AppMetaCopyWithImpl(this._self, this._then);

  final AppMeta _self;
  final $Res Function(AppMeta) _then;

/// Create a copy of AppMeta
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? minSupportedAppVersion = null,Object? latestAppVersion = null,Object? locales = null,Object? contentLocales = null,}) {
  return _then(AppMeta(
minSupportedAppVersion: null == minSupportedAppVersion ? _self.minSupportedAppVersion : minSupportedAppVersion // ignore: cast_nullable_to_non_nullable
as String,latestAppVersion: null == latestAppVersion ? _self.latestAppVersion : latestAppVersion // ignore: cast_nullable_to_non_nullable
as String,locales: null == locales ? _self.locales : locales // ignore: cast_nullable_to_non_nullable
as List<String>,contentLocales: null == contentLocales ? _self.contentLocales : contentLocales // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [AppMeta].
extension AppMetaPatterns on AppMeta {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AppMeta value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AppMeta() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AppMeta value)  $default,){
final _that = this;
switch (_that) {
case _AppMeta():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AppMeta value)?  $default,){
final _that = this;
switch (_that) {
case _AppMeta() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String minSupportedAppVersion,  String latestAppVersion,  List<String> locales,  List<String> contentLocales)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AppMeta() when $default != null:
return $default(_that.minSupportedAppVersion,_that.latestAppVersion,_that.locales,_that.contentLocales);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String minSupportedAppVersion,  String latestAppVersion,  List<String> locales,  List<String> contentLocales)  $default,) {final _that = this;
switch (_that) {
case _AppMeta():
return $default(_that.minSupportedAppVersion,_that.latestAppVersion,_that.locales,_that.contentLocales);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String minSupportedAppVersion,  String latestAppVersion,  List<String> locales,  List<String> contentLocales)?  $default,) {final _that = this;
switch (_that) {
case _AppMeta() when $default != null:
return $default(_that.minSupportedAppVersion,_that.latestAppVersion,_that.locales,_that.contentLocales);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AppMeta extends AppMeta {
  const _AppMeta({required this.minSupportedAppVersion, required this.latestAppVersion,  List<String> locales = const <String>[],  List<String> contentLocales = const <String>[]}): _locales = locales,_contentLocales = contentLocales,super._();
  factory _AppMeta.fromJson(Map<String, dynamic> json) => _$AppMetaFromJson(json);

@override final  String minSupportedAppVersion;
@override final  String latestAppVersion;
 final  List<String> _locales;
@override@JsonKey() List<String> get locales {
  if (_locales is EqualUnmodifiableListView) return _locales;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_locales);
}

 final  List<String> _contentLocales;
@override@JsonKey() List<String> get contentLocales {
  if (_contentLocales is EqualUnmodifiableListView) return _contentLocales;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_contentLocales);
}


/// Create a copy of AppMeta
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppMetaCopyWith<_AppMeta> get copyWith => __$AppMetaCopyWithImpl<_AppMeta>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AppMetaToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppMeta&&(identical(other.minSupportedAppVersion, minSupportedAppVersion) || other.minSupportedAppVersion == minSupportedAppVersion)&&(identical(other.latestAppVersion, latestAppVersion) || other.latestAppVersion == latestAppVersion)&&const DeepCollectionEquality().equals(other.locales, _locales)&&const DeepCollectionEquality().equals(other.contentLocales, _contentLocales));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,minSupportedAppVersion,latestAppVersion,const DeepCollectionEquality().hash(_locales),const DeepCollectionEquality().hash(_contentLocales));
}

@override
String toString() {
    return 'AppMeta(minSupportedAppVersion: $minSupportedAppVersion, latestAppVersion: $latestAppVersion, locales: $locales, contentLocales: $contentLocales)';
}


}

/// @nodoc
abstract mixin class _$AppMetaCopyWith<$Res> implements $AppMetaCopyWith<$Res> {
  factory _$AppMetaCopyWith(_AppMeta value, $Res Function(_AppMeta) _then) = __$AppMetaCopyWithImpl;
@override @useResult
$Res call({
 String minSupportedAppVersion, String latestAppVersion, List<String> locales, List<String> contentLocales
});




}
/// @nodoc
class __$AppMetaCopyWithImpl<$Res>
    implements _$AppMetaCopyWith<$Res> {
  __$AppMetaCopyWithImpl(this._self, this._then);

  final _AppMeta _self;
  final $Res Function(_AppMeta) _then;

/// Create a copy of AppMeta
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? minSupportedAppVersion = null,Object? latestAppVersion = null,Object? locales = null,Object? contentLocales = null,}) {
  return _then(_AppMeta(
minSupportedAppVersion: null == minSupportedAppVersion ? _self.minSupportedAppVersion : minSupportedAppVersion // ignore: cast_nullable_to_non_nullable
as String,latestAppVersion: null == latestAppVersion ? _self.latestAppVersion : latestAppVersion // ignore: cast_nullable_to_non_nullable
as String,locales: null == locales ? _self._locales : locales // ignore: cast_nullable_to_non_nullable
as List<String>,contentLocales: null == contentLocales ? _self._contentLocales : contentLocales // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

// dart format on
