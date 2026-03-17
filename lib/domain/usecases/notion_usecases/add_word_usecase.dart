import 'package:eng_dictionary_ai/core/error/failures.dart';
import 'package:eng_dictionary_ai/core/usecases/usecases.dart';
import 'package:eng_dictionary_ai/domain/entities/insert_pages_entity/insert_pages_entity.dart';
import 'package:eng_dictionary_ai/domain/params/insert_row_params/insert_row_params.dart';
import 'package:eng_dictionary_ai/domain/usecases/notion_usecases/insert_row_usecase.dart';
import 'package:eng_dictionary_ai/domain/usecases/notion_usecases/translate_with_context_usecase.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

@injectable
class AddWordUseCase implements UseCase<List<InsertPagesEntity>, String> {
  final TranslateWithContextUseCase _translateUseCase;
  final InsertRowUseCase _insertRowUseCase;

  AddWordUseCase(
    this._translateUseCase,
    this._insertRowUseCase,
  );

  @override
  Future<Either<Failure, List<InsertPagesEntity>>> call(String params) async {
    final translationResult = await _translateUseCase(params).run();

    return translationResult.fold(
      (failure) => Left(failure),
      (translation) async {
        return _insertRowUseCase(
          InsertRowParams(
            dictionary: params,
            meaning: translation.meaning,
            context: translation.context,
          ),
        );
      },
    );
  }
} 