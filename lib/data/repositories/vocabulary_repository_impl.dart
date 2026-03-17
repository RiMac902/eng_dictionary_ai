import 'package:eng_dictionary_ai/core/error/failures.dart';
import 'package:eng_dictionary_ai/core/services/srs_scheduler.dart';
import 'package:eng_dictionary_ai/data/datasources/local/local_words_data_source.dart';
import 'package:eng_dictionary_ai/domain/entities/insert_pages_entity/insert_pages_entity.dart';
import 'package:eng_dictionary_ai/domain/entities/review_card_entity.dart';
import 'package:eng_dictionary_ai/domain/params/insert_row_params/insert_row_params.dart';
import 'package:eng_dictionary_ai/domain/repositories/notion_database_repository.dart';
import 'package:eng_dictionary_ai/domain/repositories/vocabulary_repository.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: VocabularyRepository)
class VocabularyRepositoryImpl implements VocabularyRepository {
  VocabularyRepositoryImpl(
    this._local,
    this._notion,
  );

  final LocalWordsDataSource _local;
  final NotionDatabaseRepository _notion;

  @override
  Future<List<InsertPagesEntity>> getWords() => _local.getAllWords();

  @override
  Future<InsertPagesEntity> addWord(InsertRowParams params) =>
      _local.insertWord(params);

  @override
  Future<bool> hasUnsyncedWords() async {
    final list = await _local.getUnsyncedWords();
    return list.isNotEmpty;
  }

  @override
  Future<List<ReviewCardEntity>> getReviewQueue() => _local.getReviewQueue();

  @override
  Future<void> updateReviewSrs(String cardId, SrsState state) =>
      _local.updateSrs(cardId, state);

  @override
  Future<Either<NotionApiFailure, void>> importFromNotion() async {
    final result = await _notion.fetchWords();
    if (result.isLeft()) {
      return result.fold(
        (l) => Left<NotionApiFailure, void>(l),
        (_) => throw StateError('unreachable'),
      );
    }
    final list = result.fold((_) => <InsertPagesEntity>[], (r) => r);
    for (final entity in list) {
      await _local.insertFromNotion(entity);
    }
    return const Right(null);
  }

  static int? _localIdFrom(InsertPagesEntity e) {
    if (!e.id.startsWith('local_')) return null;
    return int.tryParse(e.id.replaceFirst('local_', ''));
  }

  @override
  Future<Either<NotionApiFailure, void>> syncToNotion() async {
    final unsynced = await _local.getUnsyncedWords();
    for (final entity in unsynced) {
      final localId = _localIdFrom(entity);
      if (localId == null) continue;
      final params = InsertRowParams(
        dictionary: entity.word,
        meaning: entity.meaning,
        context: entity.context,
        status: entity.status,
      );
      final result = await _notion.insertRow(params);
      final Either<NotionApiFailure, InsertPagesEntity> res = result.fold(
        Left.new,
        (list) => list.isEmpty
            ? Left(NotionApiFailure('Empty response'))
            : Right(list.first),
      );
      if (res.isLeft()) {
        return res.fold(
          (l) => Left<NotionApiFailure, void>(l),
          (_) => throw StateError('unreachable'),
        );
      }
      final created =
          res.fold((_) => throw StateError('unreachable'), (c) => c);
      await _local.updateSynced(localId, created.id, created.url);
    }
    return const Right(null);
  }
}
