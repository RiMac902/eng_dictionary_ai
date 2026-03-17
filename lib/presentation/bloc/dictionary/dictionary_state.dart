part of 'dictionary_bloc.dart';

@freezed
abstract class DictionaryState with _$DictionaryState {
  const factory DictionaryState({
    @Default(false) bool isLoading,
    @Default(false) bool isSaving,
    @Default(false) bool isSuccess,
    String? word,
    @Default('') String meaning,
    @Default('') String context,
    String? error,
  }) = _DictionaryState;
}
