import 'package:eng_dictionary_ai/core/error/failures.dart';
import 'package:eng_dictionary_ai/core/services/srs_scheduler.dart';
import 'package:eng_dictionary_ai/domain/entities/insert_pages_entity/insert_pages_entity.dart';
import 'package:eng_dictionary_ai/domain/entities/review_card_entity.dart';
import 'package:eng_dictionary_ai/domain/params/insert_row_params/insert_row_params.dart';
import 'package:fpdart/fpdart.dart';

abstract interface class NotionDatabaseRepository {
  Future<Either<NotionApiFailure, List<ReviewCardEntity>>> fetchReviewQueue();
  Future<Either<NotionApiFailure, ReviewCardEntity>> updateReviewState(
    String pageId,
    SrsState state,
  );
  Future<Either<NotionApiFailure, List<InsertPagesEntity>>> fetchWords();
  Future<Either<NotionApiFailure, List<InsertPagesEntity>>> insertRow(InsertRowParams params);
}
