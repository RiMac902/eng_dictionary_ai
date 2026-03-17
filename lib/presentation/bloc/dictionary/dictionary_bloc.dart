import 'package:bloc/bloc.dart';
import 'package:eng_dictionary_ai/domain/entities/translate_with_context_entity/translate_with_context_entity.dart';
import 'package:eng_dictionary_ai/domain/params/insert_row_params/insert_row_params.dart';
import 'package:eng_dictionary_ai/domain/repositories/vocabulary_repository.dart';
import 'package:eng_dictionary_ai/domain/usecases/notion_usecases/translate_with_context_usecase.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

part 'dictionary_event.dart';
part 'dictionary_state.dart';
part 'dictionary_bloc.freezed.dart';

@injectable
class DictionaryBloc extends Bloc<DictionaryEvent, DictionaryState> {
  final TranslateWithContextUseCase _translateWithContextUseCase;
  final VocabularyRepository _vocabularyRepository;

  DictionaryBloc(this._translateWithContextUseCase, this._vocabularyRepository)
    : super(const DictionaryState()) {
    on<DictionaryEvent>((event, emit) async {
      switch (event) {
        case Started():
          await _onStarted(event, emit);
        case AddWord():
          await _onAddWord(event, emit);
      }
    });
  }

  Future<void> _onStarted(
    DictionaryEvent event,
    Emitter<DictionaryState> emit,
  ) async {}

  Future<void> _onAddWord(AddWord event, Emitter<DictionaryState> emit) async {
    emit(
      state.copyWith(
        isLoading: true,
        isSaving: false,
        isSuccess: false,
        error: null,
        word: event.word,
        meaning: '',
        context: '',
      ),
    );

    try {
      TranslateWithContextEntity? finalTranslation;

      await for (final chunk in _translateWithContextUseCase.stream(
        event.word,
      )) {
        finalTranslation = chunk;
        if (emit.isDone) {
          return;
        }

        emit(
          state.copyWith(
            isLoading: true,
            isSaving: false,
            isSuccess: false,
            error: null,
            word: event.word,
            meaning: chunk.meaning,
            context: chunk.context,
          ),
        );
      }

      if (finalTranslation == null) {
        emit(
          state.copyWith(
            isLoading: false,
            isSaving: false,
            isSuccess: false,
            error: 'Empty response from OpenAI',
          ),
        );
        return;
      }

      emit(
        state.copyWith(
          isLoading: false,
          isSaving: true,
          isSuccess: false,
          error: null,
        ),
      );

      await _vocabularyRepository.addWord(
        InsertRowParams(
          dictionary: event.word,
          meaning: finalTranslation.meaning,
          context: finalTranslation.context,
        ),
      );

      emit(
        state.copyWith(
          isLoading: false,
          isSaving: false,
          isSuccess: true,
          error: null,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          isLoading: false,
          isSaving: false,
          isSuccess: false,
          error: e.toString(),
        ),
      );
    }
  }
}
