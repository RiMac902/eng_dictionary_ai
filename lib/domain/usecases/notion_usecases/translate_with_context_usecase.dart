import 'package:eng_dictionary_ai/core/error/failures.dart';
import 'package:eng_dictionary_ai/core/services/openai_service.dart';
import 'package:eng_dictionary_ai/core/usecases/usecases.dart';
import 'package:eng_dictionary_ai/domain/entities/translate_with_context_entity/translate_with_context_entity.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

@injectable
class TranslateWithContextUseCase
    implements TaskUseCase<TranslateWithContextEntity, String> {
  final OpenAiService _openAiService;

  TranslateWithContextUseCase(this._openAiService);

  @override
  TaskEither<AiFailure, TranslateWithContextEntity> call(String params) {
    return _openAiService
        .translateWithContext(params)
        .map(
          (model) => TranslateWithContextEntity(
            meaning: model.translated,
            context: model.context,
          ),
        );
  }

  Stream<TranslateWithContextEntity> stream(String params) {
    return _openAiService
        .streamTranslateWithContext(params)
        .map(
          (model) => TranslateWithContextEntity(
            meaning: model.translated,
            context: model.context,
          ),
        );
  }
}
