import 'package:freezed_annotation/freezed_annotation.dart';

part 'database_model.freezed.dart';
part 'database_model.g.dart';

@freezed
abstract class DatabaseModel with _$DatabaseModel {
  const factory DatabaseModel({
    required String object,
    required String id,
    @JsonKey(name: 'created_time') required String createdTime,
    @JsonKey(name: 'last_edited_time') required String lastEditedTime,
    IconModel? icon,
    CoverModel? cover,
    required String url,
    required List<TitleModel> title,
    required Map<String, PropertyModel> properties,
    required ParentModel parent,
    required bool archived,
    @JsonKey(name: 'is_inline') bool? isInline,
  }) = _DatabaseModel;

  factory DatabaseModel.fromJson(Map<String, dynamic> json) => _$DatabaseModelFromJson(json);
}

@freezed
abstract class IconModel with _$IconModel {
  const factory IconModel({
    required String type,
    String? emoji,
  }) = _IconModel;

  factory IconModel.fromJson(Map<String, dynamic> json) => _$IconModelFromJson(json);
}

@freezed
abstract class CoverModel with _$CoverModel {
  const factory CoverModel({
    required String type,
    ExternalModel? external,
  }) = _CoverModel;

  factory CoverModel.fromJson(Map<String, dynamic> json) => _$CoverModelFromJson(json);
}

@freezed
abstract class ExternalModel with _$ExternalModel {
  const factory ExternalModel({
    required String url,
  }) = _ExternalModel;

  factory ExternalModel.fromJson(Map<String, dynamic> json) => _$ExternalModelFromJson(json);
}

@freezed
abstract class TitleModel with _$TitleModel {
  const factory TitleModel({
    required String type,
    required TextModel text,
    required AnnotationsModel annotations,
    @JsonKey(name: 'plain_text') required String plainText,
    String? href,
  }) = _TitleModel;

  factory TitleModel.fromJson(Map<String, dynamic> json) => _$TitleModelFromJson(json);
}

@freezed
abstract class TextModel with _$TextModel {
  const factory TextModel({
    required String content,
    String? link,
  }) = _TextModel;

  factory TextModel.fromJson(Map<String, dynamic> json) => _$TextModelFromJson(json);
}

@freezed
abstract class AnnotationsModel with _$AnnotationsModel {
  const factory AnnotationsModel({
    required bool bold,
    required bool italic,
    required bool strikethrough,
    required bool underline,
    required bool code,
    required String color,
  }) = _AnnotationsModel;

  factory AnnotationsModel.fromJson(Map<String, dynamic> json) => _$AnnotationsModelFromJson(json);
}

@freezed
abstract class PropertyModel with _$PropertyModel {
  const factory PropertyModel({
    required String id,
    required String name,
    required String type,
    Map<String, dynamic>? people,
    Map<String, dynamic>? checkbox,
    Map<String, dynamic>? number,
    @JsonKey(name: 'rich_text') Map<String, dynamic>? richText,
    Map<String, dynamic>? date,
    Map<String, dynamic>? relation,
    Map<String, dynamic>? rollup,
    @JsonKey(name: 'multi_select') Map<String, dynamic>? multiSelect,
    Map<String, dynamic>? files,
    Map<String, dynamic>? select,
    Map<String, dynamic>? title,
  }) = _PropertyModel;

  factory PropertyModel.fromJson(Map<String, dynamic> json) => _$PropertyModelFromJson(json);
}

@freezed
abstract class ParentModel with _$ParentModel {
  const factory ParentModel({
    required String type,
    @JsonKey(name: 'page_id') required String pageId,
  }) = _ParentModel;

  factory ParentModel.fromJson(Map<String, dynamic> json) => _$ParentModelFromJson(json);
}
