part of 'dictionary_bloc.dart';

@freezed
sealed class DictionaryEvent with _$DictionaryEvent {
  const factory DictionaryEvent.started() = Started;
  const factory DictionaryEvent.addWord(String word) = AddWord;
}