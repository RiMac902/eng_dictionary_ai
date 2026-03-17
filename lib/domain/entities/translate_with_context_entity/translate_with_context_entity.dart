import 'package:freezed_annotation/freezed_annotation.dart';

part 'translate_with_context_entity.freezed.dart';
part 'translate_with_context_entity.g.dart';

@freezed
abstract class TranslateWithContextEntity with _$TranslateWithContextEntity {
  const factory TranslateWithContextEntity({
    required String meaning,
    required String context,
  }) = _TranslateWithContextEntity;

  factory TranslateWithContextEntity.fromJson(Map<String, dynamic> json) => 
      _$TranslateWithContextEntityFromJson(json);
}
