import 'package:dio/dio.dart';
import 'package:eng_dictionary_ai/core/constants/status_constants.dart';
import 'package:eng_dictionary_ai/core/error/failures.dart';
import 'package:eng_dictionary_ai/core/services/openai_service.dart';
import 'package:eng_dictionary_ai/core/services/srs_scheduler.dart';
import 'package:eng_dictionary_ai/data/models/translate_with_context_model/translate_with_context_model.dart';
import 'package:eng_dictionary_ai/domain/entities/insert_pages_entity/insert_pages_entity.dart';
import 'package:eng_dictionary_ai/domain/entities/review_card_entity.dart';
import 'package:eng_dictionary_ai/domain/params/insert_row_params/insert_row_params.dart';
import 'package:eng_dictionary_ai/domain/repositories/notion_database_repository.dart';
import 'package:eng_dictionary_ai/domain/usecases/notion_usecases/insert_row_usecase.dart';
import 'package:eng_dictionary_ai/domain/usecases/notion_usecases/translate_with_context_usecase.dart';
import 'package:eng_dictionary_ai/presentation/bloc/dictionary/dictionary_bloc.dart';
import 'package:eng_dictionary_ai/presentation/pages/home_page.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';

void main() {
  testWidgets('Home page shows input and placeholder', (
    WidgetTester tester,
  ) async {
    final bloc = DictionaryBloc(
      TranslateWithContextUseCase(_FakeOpenAiService()),
      InsertRowUseCase(_FakeNotionDatabaseRepository()),
    );

    await tester.pumpWidget(
      CupertinoApp(
        home: BlocProvider.value(value: bloc, child: const HomePage()),
      ),
    );

    expect(find.text('English Dictionary'), findsOneWidget);
    expect(
      find.text('Enter a word to see the translation and example here.'),
      findsOneWidget,
    );
    expect(find.byType(CupertinoTextField), findsOneWidget);
  });
}

class _FakeOpenAiService extends OpenAiService {
  _FakeOpenAiService() : super(Dio());

  @override
  TaskEither<AiFailure, TranslateWithContextModel> translateWithContext(
    String word,
  ) {
    return TaskEither.of(
      const TranslateWithContextModel(
        translated: 'тест',
        context: 'This is a short test context.',
      ),
    );
  }

  @override
  Stream<TranslateWithContextModel> streamTranslateWithContext(
    String word,
  ) async* {
    yield const TranslateWithContextModel(
      translated: 'тест',
      context: 'This is a short test context.',
    );
  }
}

class _FakeNotionDatabaseRepository implements NotionDatabaseRepository {
  @override
  Future<Either<NotionApiFailure, List<ReviewCardEntity>>>
  fetchReviewQueue() async {
    return const Right([]);
  }

  @override
  Future<Either<NotionApiFailure, List<InsertPagesEntity>>> fetchWords() async {
    return const Right([]);
  }

  @override
  Future<Either<NotionApiFailure, List<InsertPagesEntity>>> insertRow(
    InsertRowParams params,
  ) async {
    return Right([
      InsertPagesEntity(
        id: '1',
        url: 'https://example.com',
        word: params.dictionary,
        meaning: params.meaning,
        context: params.context,
        status: NotionStatus.todo,
        createdAt: DateTime(2024),
        lastEditedAt: DateTime(2024),
      ),
    ]);
  }

  @override
  Future<Either<NotionApiFailure, ReviewCardEntity>> updateReviewState(
    String pageId,
    SrsState state,
  ) async {
    return Left(NotionApiFailure('Not implemented in test'));
  }
}
