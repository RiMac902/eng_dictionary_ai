import 'package:eng_dictionary_ai/core/constants/status_constants.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'insert_pages_entity.freezed.dart';
part 'insert_pages_entity.g.dart';

@freezed
abstract class InsertPagesEntity with _$InsertPagesEntity {
  const factory InsertPagesEntity({
    required String id,
    required String url,
    required String word,
    required String meaning,
    required String context,
    required NotionStatus status,
    @JsonKey(name: 'created_time') required DateTime createdAt,
    @JsonKey(name: 'last_edited_time') required DateTime lastEditedAt,
  }) = _InsertPagesEntity;

  factory InsertPagesEntity.fromJson(Map<String, dynamic> json) => _$InsertPagesEntityFromJson(json);
}
