import 'package:eng_dictionary_ai/core/constants/status_constants.dart';
import 'package:eng_dictionary_ai/core/error/failures.dart';
import 'package:eng_dictionary_ai/data/datasources/remote/notion_database_remote_data_source.dart';
import 'package:eng_dictionary_ai/data/models/pages_model/pages_model.dart';
import 'package:eng_dictionary_ai/data/models/review_card_model.dart';
import 'package:eng_dictionary_ai/domain/entities/insert_pages_entity/insert_pages_entity.dart';
import 'package:eng_dictionary_ai/domain/entities/review_card_entity.dart';
import 'package:eng_dictionary_ai/domain/params/insert_row_params/insert_row_params.dart';
import 'package:eng_dictionary_ai/domain/repositories/notion_database_repository.dart';
import 'package:eng_dictionary_ai/core/services/srs_scheduler.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'dart:developer' as dev;

@Injectable(as: NotionDatabaseRepository)
class NotionDatabaseRepositoryImpl implements NotionDatabaseRepository {
  final NotionDatabaseRemoteDataSource _remoteDataSource;

  NotionDatabaseRepositoryImpl(this._remoteDataSource);

  @override
  Future<Either<NotionApiFailure, List<ReviewCardEntity>>> fetchReviewQueue() async {
    final result = await _remoteDataSource.fetchReviewQueue();
    return result.map((response) => response.map(_mapReviewToEntity).toList());
  }

  @override
  Future<Either<NotionApiFailure, ReviewCardEntity>> updateReviewState(
    String pageId,
    SrsState state,
  ) async {
    final result = await _remoteDataSource.updateReviewState(pageId, state);
    return result.map(_mapReviewToEntity);
  }

  @override
  Future<Either<NotionApiFailure, List<InsertPagesEntity>>> fetchWords() async {
    final result = await _remoteDataSource.fetchWords();
    return result.map((response) => response.map(_mapToEntity).toList());
  }

  @override
  Future<Either<NotionApiFailure, List<InsertPagesEntity>>> insertRow(InsertRowParams params) async {
    final result = await _remoteDataSource.insertRow(params);
    
    return result.map((response) => response.map(_mapToEntity).toList());
  }

  InsertPagesEntity _mapToEntity(InsertPagesResponseModel model) {
    dev.log('Mapping Notion response to entity', name: 'NotionDatabaseRepository');

    final dictionary = _firstPlainTextFromTitle(model.properties.dictionary.title);
    final meaning = _firstPlainTextFromRichText(model.properties.meaning.richText);
    final context = _firstPlainTextFromRichText(model.properties.context.richText);
    final status = NotionStatus.fromString(model.properties.status.status.name);

    dev.log('Extracted data:', name: 'NotionDatabaseRepository');
    dev.log('Dictionary: $dictionary', name: 'NotionDatabaseRepository');
    dev.log('Meaning: $meaning', name: 'NotionDatabaseRepository');
    dev.log('Context: $context', name: 'NotionDatabaseRepository');
    dev.log('Status: ${status.value}', name: 'NotionDatabaseRepository');

    return InsertPagesEntity(
      id: model.id,
      url: model.url,
      word: dictionary,
      meaning: meaning,
      context: context,
      status: status,
      createdAt: _parseDate(model.createdTime),
      lastEditedAt: _parseDate(model.lastEditedTime),
    );
  }

  String _firstPlainTextFromTitle(List<TitleText> items) {
    if (items.isEmpty) return '';
    return items.first.plainText;
  }

  String _firstPlainTextFromRichText(List<RichText> items) {
    if (items.isEmpty) return '';
    return items.first.plainText;
  }

  DateTime _parseDate(String value) {
    return DateTime.tryParse(value) ?? DateTime.fromMillisecondsSinceEpoch(0);
  }

  ReviewCardEntity _mapReviewToEntity(ReviewCardModel model) {
    return ReviewCardEntity(
      id: model.id,
      url: model.url,
      word: model.word,
      meaning: model.meaning,
      context: model.context,
      status: model.status,
      ease: model.ease,
      interval: model.interval,
      repetitions: model.repetitions,
      lastReviewed: model.lastReviewed,
      nextReview: model.nextReview,
    );
  }
}
