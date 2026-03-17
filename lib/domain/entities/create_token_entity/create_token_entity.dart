import 'package:freezed_annotation/freezed_annotation.dart';

part 'create_token_entity.freezed.dart';

@freezed
sealed class CreateTokenEntity with _$CreateTokenEntity {
  const factory CreateTokenEntity({
    required String accessToken,
    required String botId,
    String? duplicatedTemplateId,
    required NotionOwner owner,
    required String workspaceIcon,
    required String workspaceId,
    required String workspaceName,
  }) = _CreateTokenEntity;
}

@freezed
sealed class NotionOwner with _$NotionOwner {
  const factory NotionOwner({
    required String type,
    required bool workspace,
  }) = _NotionOwner;
}

@freezed
sealed class NotionErrorEntity with _$NotionErrorEntity {
  const factory NotionErrorEntity({
    required String error,
    required String errorDescription,
  }) = _NotionErrorEntity;
} 