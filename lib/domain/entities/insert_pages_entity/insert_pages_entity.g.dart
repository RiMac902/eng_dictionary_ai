// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'insert_pages_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_InsertPagesEntity _$InsertPagesEntityFromJson(Map<String, dynamic> json) =>
    _InsertPagesEntity(
      id: json['id'] as String,
      url: json['url'] as String,
      word: json['word'] as String,
      meaning: json['meaning'] as String,
      context: json['context'] as String,
      status: $enumDecode(_$NotionStatusEnumMap, json['status']),
      createdAt: DateTime.parse(json['created_time'] as String),
      lastEditedAt: DateTime.parse(json['last_edited_time'] as String),
    );

Map<String, dynamic> _$InsertPagesEntityToJson(_InsertPagesEntity instance) =>
    <String, dynamic>{
      'id': instance.id,
      'url': instance.url,
      'word': instance.word,
      'meaning': instance.meaning,
      'context': instance.context,
      'status': _$NotionStatusEnumMap[instance.status]!,
      'created_time': instance.createdAt.toIso8601String(),
      'last_edited_time': instance.lastEditedAt.toIso8601String(),
    };

const _$NotionStatusEnumMap = {
  NotionStatus.inProgress: 'inProgress',
  NotionStatus.todo: 'todo',
  NotionStatus.done: 'done',
};
