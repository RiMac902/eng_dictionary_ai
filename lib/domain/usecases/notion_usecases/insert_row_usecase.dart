import 'package:eng_dictionary_ai/core/error/failures.dart';
import 'package:eng_dictionary_ai/core/usecases/usecases.dart';
import 'package:eng_dictionary_ai/domain/entities/insert_pages_entity/insert_pages_entity.dart';
import 'package:eng_dictionary_ai/domain/params/insert_row_params/insert_row_params.dart';
import 'package:eng_dictionary_ai/domain/repositories/notion_database_repository.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

@injectable
class InsertRowUseCase
    implements UseCase<List<InsertPagesEntity>, InsertRowParams> {
  final NotionDatabaseRepository _notionDatabaseRepository;

  InsertRowUseCase(this._notionDatabaseRepository);

  @override
  Future<Either<NotionApiFailure, List<InsertPagesEntity>>> call(
    InsertRowParams params,
  ) async {
    return _notionDatabaseRepository.insertRow(params);
  }
}
