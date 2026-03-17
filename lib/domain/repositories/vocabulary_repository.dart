import 'package:eng_dictionary_ai/core/error/failures.dart';
import 'package:eng_dictionary_ai/core/services/srs_scheduler.dart';
import 'package:eng_dictionary_ai/domain/entities/insert_pages_entity/insert_pages_entity.dart';
import 'package:eng_dictionary_ai/domain/entities/review_card_entity.dart';
import 'package:eng_dictionary_ai/domain/params/insert_row_params/insert_row_params.dart';
import 'package:fpdart/fpdart.dart';

abstract interface class VocabularyRepository {
  Future<List<InsertPagesEntity>> getWords();
  Future<InsertPagesEntity> addWord(InsertRowParams params);
  Future<Either<NotionApiFailure, void>> syncToNotion();
  Future<Either<NotionApiFailure, void>> importFromNotion();
  Future<bool> hasUnsyncedWords();
  Future<List<ReviewCardEntity>> getReviewQueue();
  Future<void> updateReviewSrs(String cardId, SrsState state);
}
