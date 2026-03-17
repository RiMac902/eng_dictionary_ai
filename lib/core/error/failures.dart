import 'package:freezed_annotation/freezed_annotation.dart';

part 'failures.freezed.dart';

@freezed
abstract class Failure with _$Failure {
  const factory Failure.serverError() = ServerFailure;
  const factory Failure.notionApiError(String error) = NotionApiFailure;
  const factory Failure.aiError(String message) = AiFailure;
}
