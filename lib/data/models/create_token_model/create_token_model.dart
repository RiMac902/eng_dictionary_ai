import 'package:freezed_annotation/freezed_annotation.dart';

part 'create_token_model.freezed.dart';
part 'create_token_model.g.dart';

@freezed
abstract class CreateTokenModel with _$CreateTokenModel {
  const factory CreateTokenModel({
    required String accessToken,
    required String botId,
    String? duplicatedTemplateId,
    required NotionOwner owner,
    required String workspaceIcon,
    required String workspaceId,
    required String workspaceName,
  }) = _CreateTokenModel;

  factory CreateTokenModel.fromJson(Map<String, dynamic> json) => _$CreateTokenModelFromJson(json);
}

@freezed
abstract class NotionOwner with _$NotionOwner {
  const factory NotionOwner({
    required bool workspace,
  }) = _NotionOwner;

  factory NotionOwner.fromJson(Map<String, dynamic> json) => _$NotionOwnerFromJson(json);
}

@freezed
abstract class NotionErrorModel with _$NotionErrorModel {
  const factory NotionErrorModel({
    required String error,
    required String errorDescription,
  }) = _NotionErrorModel;

  factory NotionErrorModel.fromJson(Map<String, dynamic> json) => _$NotionErrorModelFromJson(json);
}
