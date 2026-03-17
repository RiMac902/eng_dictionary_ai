import 'package:eng_dictionary_ai/core/constants/status_constants.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'insert_row_params.freezed.dart';
part 'insert_row_params.g.dart';

@freezed
abstract class InsertRowParams with _$InsertRowParams {
  const factory InsertRowParams({
    required String dictionary,
    required String meaning,
    required String context,
    @Default(NotionStatus.todo) NotionStatus status,
  }) = _InsertRowParams;

  factory InsertRowParams.fromJson(Map<String, dynamic> json) => _$InsertRowParamsFromJson(json);
}
