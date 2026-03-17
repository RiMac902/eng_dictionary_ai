import 'package:eng_dictionary_ai/core/constants/status_constants.dart';
import 'package:eng_dictionary_ai/core/database/app_database.dart';
import 'package:eng_dictionary_ai/core/services/srs_scheduler.dart';
import 'package:eng_dictionary_ai/domain/entities/insert_pages_entity/insert_pages_entity.dart';
import 'package:eng_dictionary_ai/domain/entities/review_card_entity.dart';
import 'package:eng_dictionary_ai/domain/params/insert_row_params/insert_row_params.dart';
import 'package:injectable/injectable.dart';

abstract interface class LocalWordsDataSource {
  Future<List<InsertPagesEntity>> getAllWords();
  Future<InsertPagesEntity> insertWord(InsertRowParams params);
  Future<void> updateSynced(int localId, String notionPageId, String url);
  Future<List<InsertPagesEntity>> getUnsyncedWords();
  Future<bool> hasNotionPageId(String notionPageId);
  Future<void> insertFromNotion(InsertPagesEntity entity);
  Future<List<ReviewCardEntity>> getReviewQueue();
  Future<void> updateSrs(String rowId, SrsState state);
}

@Injectable(as: LocalWordsDataSource)
class LocalWordsDataSourceImpl implements LocalWordsDataSource {
  LocalWordsDataSourceImpl(this._db);

  final AppDatabase _db;

  @override
  Future<List<InsertPagesEntity>> getAllWords() async {
    final database = await _db.db;
    final rows = await database.query(
      tableLocalWords,
      orderBy: 'created_at DESC',
    );
    return rows.map(_rowToEntity).toList();
  }

  @override
  Future<InsertPagesEntity> insertWord(InsertRowParams params) async {
    final database = await _db.db;
    final now = DateTime.now().millisecondsSinceEpoch;
    final id = await database.insert(tableLocalWords, {
      'word': params.dictionary,
      'meaning': params.meaning,
      'context': params.context,
      'status': params.status.value,
      'notion_page_id': null,
      'url': null,
      'synced_at': null,
      'created_at': now,
      'last_edited_at': now,
    });
    final row = (await database.query(
      tableLocalWords,
      where: 'id = ?',
      whereArgs: [id],
    ))
        .first;
    return _rowToEntity(row);
  }

  @override
  Future<void> updateSynced(int localId, String notionPageId, String url) async {
    final database = await _db.db;
    await database.update(
      tableLocalWords,
      {
        'notion_page_id': notionPageId,
        'url': url,
        'synced_at': DateTime.now().millisecondsSinceEpoch,
      },
      where: 'id = ?',
      whereArgs: [localId],
    );
  }

  @override
  Future<List<InsertPagesEntity>> getUnsyncedWords() async {
    final database = await _db.db;
    final rows = await database.query(
      tableLocalWords,
      where: 'synced_at IS NULL',
      orderBy: 'created_at DESC',
    );
    return rows.map(_rowToEntity).toList();
  }

  @override
  Future<bool> hasNotionPageId(String notionPageId) async {
    final database = await _db.db;
    final rows = await database.query(
      tableLocalWords,
      where: 'notion_page_id = ?',
      whereArgs: [notionPageId],
      limit: 1,
    );
    return rows.isNotEmpty;
  }

  @override
  Future<void> insertFromNotion(InsertPagesEntity entity) async {
    final database = await _db.db;
    final exists = await hasNotionPageId(entity.id);
    if (exists) return;
    await database.insert(tableLocalWords, {
      'word': entity.word,
      'meaning': entity.meaning,
      'context': entity.context,
      'status': entity.status.value,
      'notion_page_id': entity.id,
      'url': entity.url,
      'synced_at': DateTime.now().millisecondsSinceEpoch,
      'created_at': entity.createdAt.millisecondsSinceEpoch,
      'last_edited_at': entity.lastEditedAt.millisecondsSinceEpoch,
    });
  }

  @override
  Future<List<ReviewCardEntity>> getReviewQueue() async {
    final database = await _db.db;
    final nowStart = DateTime.now();
    final todayStartMs = DateTime(nowStart.year, nowStart.month, nowStart.day)
        .millisecondsSinceEpoch;
    final rows = await database.rawQuery('''
      SELECT * FROM $tableLocalWords
      WHERE next_review IS NULL OR next_review <= ?
      ORDER BY next_review ASC NULLS LAST
      LIMIT 50
    ''', [todayStartMs]);
    return rows.map(_rowToReviewEntity).toList();
  }

  @override
  Future<void> updateSrs(String rowId, SrsState state) async {
    final database = await _db.db;
    final lastMs = state.lastReviewed?.millisecondsSinceEpoch;
    final nextMs = state.nextReview?.millisecondsSinceEpoch;
    if (rowId.startsWith('local_')) {
      final id = int.tryParse(rowId.replaceFirst('local_', ''));
      if (id == null) return;
      await database.update(
        tableLocalWords,
        {
          'ease': state.ease,
          'interval': state.interval,
          'repetitions': state.repetitions,
          'last_reviewed': lastMs,
          'next_review': nextMs,
        },
        where: 'id = ?',
        whereArgs: [id],
      );
    } else {
      await database.update(
        tableLocalWords,
        {
          'ease': state.ease,
          'interval': state.interval,
          'repetitions': state.repetitions,
          'last_reviewed': lastMs,
          'next_review': nextMs,
        },
        where: 'notion_page_id = ?',
        whereArgs: [rowId],
      );
    }
  }

  ReviewCardEntity _rowToReviewEntity(Map<String, Object?> row) {
    final id = row['id'] as int;
    final notionPageId = row['notion_page_id'] as String?;
    final url = row['url'] as String?;
    final statusStr = row['status'] as String? ?? 'Todo';
    final ease = (row['ease'] as num?)?.toDouble() ?? 2.5;
    final interval = (row['interval'] as num?)?.toInt() ?? 0;
    final repetitions = (row['repetitions'] as num?)?.toInt() ?? 0;
    final lastReviewed = row['last_reviewed'] as int?;
    final nextReview = row['next_review'] as int?;
    return ReviewCardEntity(
      id: notionPageId ?? 'local_$id',
      url: url ?? '',
      word: row['word'] as String? ?? '',
      meaning: row['meaning'] as String? ?? '',
      context: row['context'] as String? ?? '',
      status: NotionStatus.fromString(statusStr),
      ease: ease,
      interval: interval,
      repetitions: repetitions,
      lastReviewed: lastReviewed != null
          ? DateTime.fromMillisecondsSinceEpoch(lastReviewed)
          : null,
      nextReview: nextReview != null
          ? DateTime.fromMillisecondsSinceEpoch(nextReview)
          : null,
    );
  }

  InsertPagesEntity _rowToEntity(Map<String, Object?> row) {
    final id = row['id'] as int;
    final notionPageId = row['notion_page_id'] as String?;
    final url = row['url'] as String?;
    final statusStr = row['status'] as String? ?? 'Todo';
    final createdAt = (row['created_at'] as int?) ?? 0;
    final lastEditedAt = (row['last_edited_at'] as int?) ?? 0;
    return InsertPagesEntity(
      id: notionPageId ?? 'local_$id',
      url: url ?? '',
      word: row['word'] as String? ?? '',
      meaning: row['meaning'] as String? ?? '',
      context: row['context'] as String? ?? '',
      status: NotionStatus.fromString(statusStr),
      createdAt: DateTime.fromMillisecondsSinceEpoch(createdAt),
      lastEditedAt: DateTime.fromMillisecondsSinceEpoch(lastEditedAt),
    );
  }
}
