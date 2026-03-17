import 'package:eng_dictionary_ai/core/error/failures.dart';
import 'package:eng_dictionary_ai/core/services/openai_service.dart';
import 'package:eng_dictionary_ai/core/services/srs_scheduler.dart';
import 'package:eng_dictionary_ai/domain/entities/review_card_entity.dart';
import 'package:eng_dictionary_ai/domain/repositories/vocabulary_repository.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

@injectable
class RateCardUseCase {
  RateCardUseCase(this._repository, this._openAi);

  final VocabularyRepository _repository;
  final OpenAiService _openAi;

  Future<Either<AiFailure, void>> call(ReviewCardEntity card, ReviewRating rating) async {
    final result = await _openAi.computeNextSrsState(card.srs, rating);
    return result.fold(
      Left.new,
      (nextState) async {
        await _repository.updateReviewSrs(card.id, nextState);
        return const Right(null);
      },
    );
  }
}
