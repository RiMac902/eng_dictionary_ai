// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DatabaseModel _$DatabaseModelFromJson(Map<String, dynamic> json) =>
    _DatabaseModel(
      object: json['object'] as String,
      id: json['id'] as String,
      createdTime: json['created_time'] as String,
      lastEditedTime: json['last_edited_time'] as String,
      icon: json['icon'] == null
          ? null
          : IconModel.fromJson(json['icon'] as Map<String, dynamic>),
      cover: json['cover'] == null
          ? null
          : CoverModel.fromJson(json['cover'] as Map<String, dynamic>),
      url: json['url'] as String,
      title: (json['title'] as List<dynamic>)
          .map((e) => TitleModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      properties: (json['properties'] as Map<String, dynamic>).map(
        (k, e) =>
            MapEntry(k, PropertyModel.fromJson(e as Map<String, dynamic>)),
      ),
      parent: ParentModel.fromJson(json['parent'] as Map<String, dynamic>),
      archived: json['archived'] as bool,
      isInline: json['is_inline'] as bool?,
    );

Map<String, dynamic> _$DatabaseModelToJson(_DatabaseModel instance) =>
    <String, dynamic>{
      'object': instance.object,
      'id': instance.id,
      'created_time': instance.createdTime,
      'last_edited_time': instance.lastEditedTime,
      'icon': instance.icon,
      'cover': instance.cover,
      'url': instance.url,
      'title': instance.title,
      'properties': instance.properties,
      'parent': instance.parent,
      'archived': instance.archived,
      'is_inline': instance.isInline,
    };

_IconModel _$IconModelFromJson(Map<String, dynamic> json) =>
    _IconModel(type: json['type'] as String, emoji: json['emoji'] as String?);

Map<String, dynamic> _$IconModelToJson(_IconModel instance) =>
    <String, dynamic>{'type': instance.type, 'emoji': instance.emoji};

_CoverModel _$CoverModelFromJson(Map<String, dynamic> json) => _CoverModel(
  type: json['type'] as String,
  external: json['external'] == null
      ? null
      : ExternalModel.fromJson(json['external'] as Map<String, dynamic>),
);

Map<String, dynamic> _$CoverModelToJson(_CoverModel instance) =>
    <String, dynamic>{'type': instance.type, 'external': instance.external};

_ExternalModel _$ExternalModelFromJson(Map<String, dynamic> json) =>
    _ExternalModel(url: json['url'] as String);

Map<String, dynamic> _$ExternalModelToJson(_ExternalModel instance) =>
    <String, dynamic>{'url': instance.url};

_TitleModel _$TitleModelFromJson(Map<String, dynamic> json) => _TitleModel(
  type: json['type'] as String,
  text: TextModel.fromJson(json['text'] as Map<String, dynamic>),
  annotations: AnnotationsModel.fromJson(
    json['annotations'] as Map<String, dynamic>,
  ),
  plainText: json['plain_text'] as String,
  href: json['href'] as String?,
);

Map<String, dynamic> _$TitleModelToJson(_TitleModel instance) =>
    <String, dynamic>{
      'type': instance.type,
      'text': instance.text,
      'annotations': instance.annotations,
      'plain_text': instance.plainText,
      'href': instance.href,
    };

_TextModel _$TextModelFromJson(Map<String, dynamic> json) => _TextModel(
  content: json['content'] as String,
  link: json['link'] as String?,
);

Map<String, dynamic> _$TextModelToJson(_TextModel instance) =>
    <String, dynamic>{'content': instance.content, 'link': instance.link};

_AnnotationsModel _$AnnotationsModelFromJson(Map<String, dynamic> json) =>
    _AnnotationsModel(
      bold: json['bold'] as bool,
      italic: json['italic'] as bool,
      strikethrough: json['strikethrough'] as bool,
      underline: json['underline'] as bool,
      code: json['code'] as bool,
      color: json['color'] as String,
    );

Map<String, dynamic> _$AnnotationsModelToJson(_AnnotationsModel instance) =>
    <String, dynamic>{
      'bold': instance.bold,
      'italic': instance.italic,
      'strikethrough': instance.strikethrough,
      'underline': instance.underline,
      'code': instance.code,
      'color': instance.color,
    };

_PropertyModel _$PropertyModelFromJson(Map<String, dynamic> json) =>
    _PropertyModel(
      id: json['id'] as String,
      name: json['name'] as String,
      type: json['type'] as String,
      people: json['people'] as Map<String, dynamic>?,
      checkbox: json['checkbox'] as Map<String, dynamic>?,
      number: json['number'] as Map<String, dynamic>?,
      richText: json['rich_text'] as Map<String, dynamic>?,
      date: json['date'] as Map<String, dynamic>?,
      relation: json['relation'] as Map<String, dynamic>?,
      rollup: json['rollup'] as Map<String, dynamic>?,
      multiSelect: json['multi_select'] as Map<String, dynamic>?,
      files: json['files'] as Map<String, dynamic>?,
      select: json['select'] as Map<String, dynamic>?,
      title: json['title'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$PropertyModelToJson(_PropertyModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'type': instance.type,
      'people': instance.people,
      'checkbox': instance.checkbox,
      'number': instance.number,
      'rich_text': instance.richText,
      'date': instance.date,
      'relation': instance.relation,
      'rollup': instance.rollup,
      'multi_select': instance.multiSelect,
      'files': instance.files,
      'select': instance.select,
      'title': instance.title,
    };

_ParentModel _$ParentModelFromJson(Map<String, dynamic> json) => _ParentModel(
  type: json['type'] as String,
  pageId: json['page_id'] as String,
);

Map<String, dynamic> _$ParentModelToJson(_ParentModel instance) =>
    <String, dynamic>{'type': instance.type, 'page_id': instance.pageId};
