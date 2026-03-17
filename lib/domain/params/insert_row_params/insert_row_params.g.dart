// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'insert_row_params.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_InsertRowParams _$InsertRowParamsFromJson(Map<String, dynamic> json) =>
    _InsertRowParams(
      dictionary: json['dictionary'] as String,
      meaning: json['meaning'] as String,
      context: json['context'] as String,
      status:
          $enumDecodeNullable(_$NotionStatusEnumMap, json['status']) ??
          NotionStatus.todo,
    );

Map<String, dynamic> _$InsertRowParamsToJson(_InsertRowParams instance) =>
    <String, dynamic>{
      'dictionary': instance.dictionary,
      'meaning': instance.meaning,
      'context': instance.context,
      'status': _$NotionStatusEnumMap[instance.status]!,
    };

const _$NotionStatusEnumMap = {
  NotionStatus.inProgress: 'inProgress',
  NotionStatus.todo: 'todo',
  NotionStatus.done: 'done',
};
