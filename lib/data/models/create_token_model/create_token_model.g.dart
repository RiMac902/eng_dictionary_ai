// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_token_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CreateTokenModel _$CreateTokenModelFromJson(Map<String, dynamic> json) =>
    _CreateTokenModel(
      accessToken: json['accessToken'] as String,
      botId: json['botId'] as String,
      duplicatedTemplateId: json['duplicatedTemplateId'] as String?,
      owner: NotionOwner.fromJson(json['owner'] as Map<String, dynamic>),
      workspaceIcon: json['workspaceIcon'] as String,
      workspaceId: json['workspaceId'] as String,
      workspaceName: json['workspaceName'] as String,
    );

Map<String, dynamic> _$CreateTokenModelToJson(_CreateTokenModel instance) =>
    <String, dynamic>{
      'accessToken': instance.accessToken,
      'botId': instance.botId,
      'duplicatedTemplateId': instance.duplicatedTemplateId,
      'owner': instance.owner,
      'workspaceIcon': instance.workspaceIcon,
      'workspaceId': instance.workspaceId,
      'workspaceName': instance.workspaceName,
    };

_NotionOwner _$NotionOwnerFromJson(Map<String, dynamic> json) =>
    _NotionOwner(workspace: json['workspace'] as bool);

Map<String, dynamic> _$NotionOwnerToJson(_NotionOwner instance) =>
    <String, dynamic>{'workspace': instance.workspace};

_NotionErrorModel _$NotionErrorModelFromJson(Map<String, dynamic> json) =>
    _NotionErrorModel(
      error: json['error'] as String,
      errorDescription: json['errorDescription'] as String,
    );

Map<String, dynamic> _$NotionErrorModelToJson(_NotionErrorModel instance) =>
    <String, dynamic>{
      'error': instance.error,
      'errorDescription': instance.errorDescription,
    };
