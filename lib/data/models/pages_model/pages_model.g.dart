// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pages_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_InsertPagesResponseModel _$InsertPagesResponseModelFromJson(
  Map<String, dynamic> json,
) => _InsertPagesResponseModel(
  object: json['object'] as String,
  id: json['id'] as String,
  createdTime: json['created_time'] as String,
  lastEditedTime: json['last_edited_time'] as String,
  createdBy: json['created_by'] as Map<String, dynamic>,
  lastEditedBy: json['last_edited_by'] as Map<String, dynamic>,
  cover: json['cover'],
  icon: json['icon'],
  parent: ParentModel.fromJson(json['parent'] as Map<String, dynamic>),
  archived: json['archived'] as bool,
  inTrash: json['in_trash'] as bool,
  properties: PropertiesModel.fromJson(
    json['properties'] as Map<String, dynamic>,
  ),
  url: json['url'] as String,
  publicUrl: json['public_url'] as String?,
  requestId: json['request_id'] as String?,
);

Map<String, dynamic> _$InsertPagesResponseModelToJson(
  _InsertPagesResponseModel instance,
) => <String, dynamic>{
  'object': instance.object,
  'id': instance.id,
  'created_time': instance.createdTime,
  'last_edited_time': instance.lastEditedTime,
  'created_by': instance.createdBy,
  'last_edited_by': instance.lastEditedBy,
  'cover': instance.cover,
  'icon': instance.icon,
  'parent': instance.parent,
  'archived': instance.archived,
  'in_trash': instance.inTrash,
  'properties': instance.properties,
  'url': instance.url,
  'public_url': instance.publicUrl,
  'request_id': instance.requestId,
};

_UserRefModel _$UserRefModelFromJson(Map<String, dynamic> json) =>
    _UserRefModel(object: json['object'] as String, id: json['id'] as String);

Map<String, dynamic> _$UserRefModelToJson(_UserRefModel instance) =>
    <String, dynamic>{'object': instance.object, 'id': instance.id};

_ParentModel _$ParentModelFromJson(Map<String, dynamic> json) => _ParentModel(
  type: json['type'] as String,
  databaseId: json['database_id'] as String,
);

Map<String, dynamic> _$ParentModelToJson(_ParentModel instance) =>
    <String, dynamic>{
      'type': instance.type,
      'database_id': instance.databaseId,
    };

_PropertiesModel _$PropertiesModelFromJson(
  Map<String, dynamic> json,
) => _PropertiesModel(
  dictionary: TitleProperty.fromJson(
    json['Dictionary'] as Map<String, dynamic>,
  ),
  meaning: RichTextProperty.fromJson(json['Meaning'] as Map<String, dynamic>),
  context: RichTextProperty.fromJson(json['Context'] as Map<String, dynamic>),
  status: StatusProperty.fromJson(json['Status'] as Map<String, dynamic>),
);

Map<String, dynamic> _$PropertiesModelToJson(_PropertiesModel instance) =>
    <String, dynamic>{
      'Dictionary': instance.dictionary,
      'Meaning': instance.meaning,
      'Context': instance.context,
      'Status': instance.status,
    };

_TitleProperty _$TitlePropertyFromJson(Map<String, dynamic> json) =>
    _TitleProperty(
      id: json['id'] as String,
      type: json['type'] as String,
      title: (json['title'] as List<dynamic>)
          .map((e) => TitleText.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$TitlePropertyToJson(_TitleProperty instance) =>
    <String, dynamic>{
      'id': instance.id,
      'type': instance.type,
      'title': instance.title,
    };

_TitleText _$TitleTextFromJson(Map<String, dynamic> json) => _TitleText(
  type: json['type'] as String,
  text: TextContent.fromJson(json['text'] as Map<String, dynamic>),
  annotations: Annotations.fromJson(
    json['annotations'] as Map<String, dynamic>,
  ),
  plainText: json['plain_text'] as String,
  href: json['href'] as String?,
);

Map<String, dynamic> _$TitleTextToJson(_TitleText instance) =>
    <String, dynamic>{
      'type': instance.type,
      'text': instance.text,
      'annotations': instance.annotations,
      'plain_text': instance.plainText,
      'href': instance.href,
    };

_TextContent _$TextContentFromJson(Map<String, dynamic> json) => _TextContent(
  content: json['content'] as String,
  link: json['link'] as String?,
);

Map<String, dynamic> _$TextContentToJson(_TextContent instance) =>
    <String, dynamic>{'content': instance.content, 'link': instance.link};

_Annotations _$AnnotationsFromJson(Map<String, dynamic> json) => _Annotations(
  bold: json['bold'] as bool,
  italic: json['italic'] as bool,
  strikethrough: json['strikethrough'] as bool,
  underline: json['underline'] as bool,
  code: json['code'] as bool,
  color: json['color'] as String,
);

Map<String, dynamic> _$AnnotationsToJson(_Annotations instance) =>
    <String, dynamic>{
      'bold': instance.bold,
      'italic': instance.italic,
      'strikethrough': instance.strikethrough,
      'underline': instance.underline,
      'code': instance.code,
      'color': instance.color,
    };

_RichTextProperty _$RichTextPropertyFromJson(Map<String, dynamic> json) =>
    _RichTextProperty(
      id: json['id'] as String,
      type: json['type'] as String,
      richText: (json['rich_text'] as List<dynamic>)
          .map((e) => RichText.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$RichTextPropertyToJson(_RichTextProperty instance) =>
    <String, dynamic>{
      'id': instance.id,
      'type': instance.type,
      'rich_text': instance.richText,
    };

_RichText _$RichTextFromJson(Map<String, dynamic> json) => _RichText(
  type: json['type'] as String,
  text: TextContent.fromJson(json['text'] as Map<String, dynamic>),
  annotations: Annotations.fromJson(
    json['annotations'] as Map<String, dynamic>,
  ),
  plainText: json['plain_text'] as String,
  href: json['href'] as String?,
);

Map<String, dynamic> _$RichTextToJson(_RichText instance) => <String, dynamic>{
  'type': instance.type,
  'text': instance.text,
  'annotations': instance.annotations,
  'plain_text': instance.plainText,
  'href': instance.href,
};

_StatusProperty _$StatusPropertyFromJson(Map<String, dynamic> json) =>
    _StatusProperty(
      id: json['id'] as String,
      type: json['type'] as String,
      status: StatusValue.fromJson(json['status'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$StatusPropertyToJson(_StatusProperty instance) =>
    <String, dynamic>{
      'id': instance.id,
      'type': instance.type,
      'status': instance.status,
    };

_StatusValue _$StatusValueFromJson(Map<String, dynamic> json) => _StatusValue(
  id: json['id'] as String,
  name: json['name'] as String,
  color: json['color'] as String,
);

Map<String, dynamic> _$StatusValueToJson(_StatusValue instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'color': instance.color,
    };
