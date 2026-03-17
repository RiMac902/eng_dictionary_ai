// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dictionary_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DictionaryEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DictionaryEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DictionaryEvent()';
}


}

/// @nodoc
class $DictionaryEventCopyWith<$Res>  {
$DictionaryEventCopyWith(DictionaryEvent _, $Res Function(DictionaryEvent) __);
}


/// @nodoc


class Started implements DictionaryEvent {
  const Started();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Started);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'DictionaryEvent.started()';
}


}




/// @nodoc


class AddWord implements DictionaryEvent {
  const AddWord(this.word);
  

 final  String word;

/// Create a copy of DictionaryEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AddWordCopyWith<AddWord> get copyWith => _$AddWordCopyWithImpl<AddWord>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AddWord&&(identical(other.word, word) || other.word == word));
}


@override
int get hashCode => Object.hash(runtimeType,word);

@override
String toString() {
  return 'DictionaryEvent.addWord(word: $word)';
}


}

/// @nodoc
abstract mixin class $AddWordCopyWith<$Res> implements $DictionaryEventCopyWith<$Res> {
  factory $AddWordCopyWith(AddWord value, $Res Function(AddWord) _then) = _$AddWordCopyWithImpl;
@useResult
$Res call({
 String word
});




}
/// @nodoc
class _$AddWordCopyWithImpl<$Res>
    implements $AddWordCopyWith<$Res> {
  _$AddWordCopyWithImpl(this._self, this._then);

  final AddWord _self;
  final $Res Function(AddWord) _then;

/// Create a copy of DictionaryEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? word = null,}) {
  return _then(AddWord(
null == word ? _self.word : word // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$DictionaryState {

 bool get isLoading; bool get isSaving; bool get isSuccess; String? get word; String get meaning; String get context; String? get error;
/// Create a copy of DictionaryState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DictionaryStateCopyWith<DictionaryState> get copyWith => _$DictionaryStateCopyWithImpl<DictionaryState>(this as DictionaryState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DictionaryState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isSaving, isSaving) || other.isSaving == isSaving)&&(identical(other.isSuccess, isSuccess) || other.isSuccess == isSuccess)&&(identical(other.word, word) || other.word == word)&&(identical(other.meaning, meaning) || other.meaning == meaning)&&(identical(other.context, context) || other.context == context)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,isSaving,isSuccess,word,meaning,context,error);

@override
String toString() {
  return 'DictionaryState(isLoading: $isLoading, isSaving: $isSaving, isSuccess: $isSuccess, word: $word, meaning: $meaning, context: $context, error: $error)';
}


}

/// @nodoc
abstract mixin class $DictionaryStateCopyWith<$Res>  {
  factory $DictionaryStateCopyWith(DictionaryState value, $Res Function(DictionaryState) _then) = _$DictionaryStateCopyWithImpl;
@useResult
$Res call({
 bool isLoading, bool isSaving, bool isSuccess, String? word, String meaning, String context, String? error
});




}
/// @nodoc
class _$DictionaryStateCopyWithImpl<$Res>
    implements $DictionaryStateCopyWith<$Res> {
  _$DictionaryStateCopyWithImpl(this._self, this._then);

  final DictionaryState _self;
  final $Res Function(DictionaryState) _then;

/// Create a copy of DictionaryState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isLoading = null,Object? isSaving = null,Object? isSuccess = null,Object? word = freezed,Object? meaning = null,Object? context = null,Object? error = freezed,}) {
  return _then(_self.copyWith(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isSaving: null == isSaving ? _self.isSaving : isSaving // ignore: cast_nullable_to_non_nullable
as bool,isSuccess: null == isSuccess ? _self.isSuccess : isSuccess // ignore: cast_nullable_to_non_nullable
as bool,word: freezed == word ? _self.word : word // ignore: cast_nullable_to_non_nullable
as String?,meaning: null == meaning ? _self.meaning : meaning // ignore: cast_nullable_to_non_nullable
as String,context: null == context ? _self.context : context // ignore: cast_nullable_to_non_nullable
as String,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// @nodoc


class _DictionaryState implements DictionaryState {
  const _DictionaryState({this.isLoading = false, this.isSaving = false, this.isSuccess = false, this.word, this.meaning = '', this.context = '', this.error});
  

@override@JsonKey() final  bool isLoading;
@override@JsonKey() final  bool isSaving;
@override@JsonKey() final  bool isSuccess;
@override final  String? word;
@override@JsonKey() final  String meaning;
@override@JsonKey() final  String context;
@override final  String? error;

/// Create a copy of DictionaryState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DictionaryStateCopyWith<_DictionaryState> get copyWith => __$DictionaryStateCopyWithImpl<_DictionaryState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DictionaryState&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isSaving, isSaving) || other.isSaving == isSaving)&&(identical(other.isSuccess, isSuccess) || other.isSuccess == isSuccess)&&(identical(other.word, word) || other.word == word)&&(identical(other.meaning, meaning) || other.meaning == meaning)&&(identical(other.context, context) || other.context == context)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading,isSaving,isSuccess,word,meaning,context,error);

@override
String toString() {
  return 'DictionaryState(isLoading: $isLoading, isSaving: $isSaving, isSuccess: $isSuccess, word: $word, meaning: $meaning, context: $context, error: $error)';
}


}

/// @nodoc
abstract mixin class _$DictionaryStateCopyWith<$Res> implements $DictionaryStateCopyWith<$Res> {
  factory _$DictionaryStateCopyWith(_DictionaryState value, $Res Function(_DictionaryState) _then) = __$DictionaryStateCopyWithImpl;
@override @useResult
$Res call({
 bool isLoading, bool isSaving, bool isSuccess, String? word, String meaning, String context, String? error
});




}
/// @nodoc
class __$DictionaryStateCopyWithImpl<$Res>
    implements _$DictionaryStateCopyWith<$Res> {
  __$DictionaryStateCopyWithImpl(this._self, this._then);

  final _DictionaryState _self;
  final $Res Function(_DictionaryState) _then;

/// Create a copy of DictionaryState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isLoading = null,Object? isSaving = null,Object? isSuccess = null,Object? word = freezed,Object? meaning = null,Object? context = null,Object? error = freezed,}) {
  return _then(_DictionaryState(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isSaving: null == isSaving ? _self.isSaving : isSaving // ignore: cast_nullable_to_non_nullable
as bool,isSuccess: null == isSuccess ? _self.isSuccess : isSuccess // ignore: cast_nullable_to_non_nullable
as bool,word: freezed == word ? _self.word : word // ignore: cast_nullable_to_non_nullable
as String?,meaning: null == meaning ? _self.meaning : meaning // ignore: cast_nullable_to_non_nullable
as String,context: null == context ? _self.context : context // ignore: cast_nullable_to_non_nullable
as String,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
