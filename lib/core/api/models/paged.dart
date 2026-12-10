import 'package:freezed_annotation/freezed_annotation.dart';

part 'paged.freezed.dart';
part 'paged.g.dart';

/// Cursor-paged list: `{ items, nextCursor }`.
@Freezed(genericArgumentFactories: true)
abstract class Paged<T> with _$Paged<T> {
  const factory Paged({required List<T> items, String? nextCursor}) = _Paged<T>;

  const Paged._();

  factory Paged.fromJson(
    Map<String, Object?> json,
    T Function(Object? json) fromJsonT,
  ) => _$PagedFromJson(json, fromJsonT);

  bool get hasMore => nextCursor != null && nextCursor!.isNotEmpty;
}
