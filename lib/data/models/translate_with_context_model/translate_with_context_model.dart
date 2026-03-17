import 'package:freezed_annotation/freezed_annotation.dart';

part 'translate_with_context_model.freezed.dart';
part 'translate_with_context_model.g.dart';

@freezed
abstract class TranslateWithContextModel with _$TranslateWithContextModel {
  const factory TranslateWithContextModel({
    required String translated,
    required String context,
  }) = _TranslateWithContextModel;

  factory TranslateWithContextModel.fromJson(Map<String, dynamic> json) => _$TranslateWithContextModelFromJson(json);
}
