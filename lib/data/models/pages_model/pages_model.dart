import 'package:freezed_annotation/freezed_annotation.dart';

part 'pages_model.freezed.dart';
part 'pages_model.g.dart';

@freezed
abstract class InsertPagesResponseModel with _$InsertPagesResponseModel {
  const factory InsertPagesResponseModel({
    required String object,
    required String id,
    @JsonKey(name: 'created_time') required String createdTime,
    @JsonKey(name: 'last_edited_time') required String lastEditedTime,
    @JsonKey(name: 'created_by') required Map<String, dynamic> createdBy,
    @JsonKey(name: 'last_edited_by') required Map<String, dynamic> lastEditedBy,
    dynamic cover,
    dynamic icon,
    required ParentModel parent,
    required bool archived,
    @JsonKey(name: 'in_trash') required bool inTrash,
    required PropertiesModel properties,
    required String url,
    @JsonKey(name: 'public_url') String? publicUrl,
    @JsonKey(name: 'request_id') String? requestId,
  }) = _InsertPagesResponseModel;

  factory InsertPagesResponseModel.fromJson(Map<String, dynamic> json) => _$InsertPagesResponseModelFromJson(json);
}

@freezed
abstract class UserRefModel with _$UserRefModel {
  const factory UserRefModel({
    required String object,
    required String id,
  }) = _UserRefModel;

  factory UserRefModel.fromJson(Map<String, dynamic> json) => _$UserRefModelFromJson(json);
}

@freezed
abstract class ParentModel with _$ParentModel {
  const factory ParentModel({
    required String type,
    @JsonKey(name: 'database_id') required String databaseId,
  }) = _ParentModel;

  factory ParentModel.fromJson(Map<String, dynamic> json) => _$ParentModelFromJson(json);
}

@freezed
abstract class PropertiesModel with _$PropertiesModel {
  const factory PropertiesModel({
    @JsonKey(name: 'Dictionary') required TitleProperty dictionary,
    @JsonKey(name: 'Meaning') required RichTextProperty meaning,
    @JsonKey(name: 'Context') required RichTextProperty context,
    @JsonKey(name: 'Status') required StatusProperty status,
  }) = _PropertiesModel;

  factory PropertiesModel.fromJson(Map<String, dynamic> json) => _$PropertiesModelFromJson(json);
}

@freezed
abstract class TitleProperty with _$TitleProperty {
  const factory TitleProperty({
    required String id,
    required String type,
    required List<TitleText> title,
  }) = _TitleProperty;

  factory TitleProperty.fromJson(Map<String, dynamic> json) => _$TitlePropertyFromJson(json);
}

@freezed
abstract class TitleText with _$TitleText {
  const factory TitleText({
    required String type,
    required TextContent text,
    required Annotations annotations,
    @JsonKey(name: 'plain_text') required String plainText,
    String? href,
  }) = _TitleText;

  factory TitleText.fromJson(Map<String, dynamic> json) => _$TitleTextFromJson(json);
}

@freezed
abstract class TextContent with _$TextContent {
  const factory TextContent({
    required String content,
    String? link,
  }) = _TextContent;

  factory TextContent.fromJson(Map<String, dynamic> json) => _$TextContentFromJson(json);
}

@freezed
abstract class Annotations with _$Annotations {
  const factory Annotations({
    required bool bold,
    required bool italic,
    required bool strikethrough,
    required bool underline,
    required bool code,
    required String color,
  }) = _Annotations;

  factory Annotations.fromJson(Map<String, dynamic> json) => _$AnnotationsFromJson(json);
}

@freezed
abstract class RichTextProperty with _$RichTextProperty {
  const factory RichTextProperty({
    required String id,
    required String type,
    @JsonKey(name: 'rich_text') required List<RichText> richText,
  }) = _RichTextProperty;

  factory RichTextProperty.fromJson(Map<String, dynamic> json) => _$RichTextPropertyFromJson(json);
}

@freezed
abstract class RichText with _$RichText {
  const factory RichText({
    required String type,
    required TextContent text,
    required Annotations annotations,
    @JsonKey(name: 'plain_text') required String plainText,
    String? href,
  }) = _RichText;

  factory RichText.fromJson(Map<String, dynamic> json) => _$RichTextFromJson(json);
}

@freezed
abstract class StatusProperty with _$StatusProperty {
  const factory StatusProperty({
    required String id,
    required String type,
    required StatusValue status,
  }) = _StatusProperty;

  factory StatusProperty.fromJson(Map<String, dynamic> json) => _$StatusPropertyFromJson(json);
}

@freezed
abstract class StatusValue with _$StatusValue {
  const factory StatusValue({
    required String id,
    required String name,
    required String color,
  }) = _StatusValue;

  factory StatusValue.fromJson(Map<String, dynamic> json) => _$StatusValueFromJson(json);
}
