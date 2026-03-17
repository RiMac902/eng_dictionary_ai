import 'package:eng_dictionary_ai/core/services/openai_service.dart';
import 'package:eng_dictionary_ai/domain/entities/review_card_entity.dart';
import 'package:eng_dictionary_ai/domain/entities/review_pack_entity.dart';
import 'package:eng_dictionary_ai/domain/repositories/vocabulary_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetReviewQueueUseCase {
  GetReviewQueueUseCase(this._repository, this._openAi);

  final VocabularyRepository _repository;
  final OpenAiService _openAi;

  Future<List<ReviewCardEntity>> call() async {
    final items = await _repository.getReviewQueue();
    final packsResult = await _openAi.suggestReviewPacks(
      items.map((e) => (id: e.id, word: e.word, nextReview: e.nextReview)).toList(),
    );
    return packsResult.fold(
      (_) => items,
      (packs) => _reorderByPacks(items, packs),
    );
  }

  List<ReviewCardEntity> _reorderByPacks(
    List<ReviewCardEntity> items,
    List<ReviewPackEntity> packs,
  ) {
    if (packs.isEmpty || packs.first.wordIds.isEmpty) return items;
    final order = packs.first.wordIds;
    final byId = {for (final e in items) e.id: e};
    final ordered = order.map((id) => byId[id]).whereType<ReviewCardEntity>().toList();
    final rest = items.where((e) => !order.contains(e.id)).toList();
    return [...ordered, ...rest];
  }
}
