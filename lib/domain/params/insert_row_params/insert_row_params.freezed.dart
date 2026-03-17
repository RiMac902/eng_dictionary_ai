// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'insert_row_params.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$InsertRowParams {

 String get dictionary; String get meaning; String get context; NotionStatus get status;
/// Create a copy of InsertRowParams
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InsertRowParamsCopyWith<InsertRowParams> get copyWith => _$InsertRowParamsCopyWithImpl<InsertRowParams>(this as InsertRowParams, _$identity);

  /// Serializes this InsertRowParams to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InsertRowParams&&(identical(other.dictionary, dictionary) || other.dictionary == dictionary)&&(identical(other.meaning, meaning) || other.meaning == meaning)&&(identical(other.context, context) || other.context == context)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,dictionary,meaning,context,status);

@override
String toString() {
  return 'InsertRowParams(dictionary: $dictionary, meaning: $meaning, context: $context, status: $status)';
}


}

/// @nodoc
abstract mixin class $InsertRowParamsCopyWith<$Res>  {
  factory $InsertRowParamsCopyWith(InsertRowParams value, $Res Function(InsertRowParams) _then) = _$InsertRowParamsCopyWithImpl;
@useResult
$Res call({
 String dictionary, String meaning, String context, NotionStatus status
});




}
/// @nodoc
class _$InsertRowParamsCopyWithImpl<$Res>
    implements $InsertRowParamsCopyWith<$Res> {
  _$InsertRowParamsCopyWithImpl(this._self, this._then);

  final InsertRowParams _self;
  final $Res Function(InsertRowParams) _then;

/// Create a copy of InsertRowParams
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? dictionary = null,Object? meaning = null,Object? context = null,Object? status = null,}) {
  return _then(_self.copyWith(
dictionary: null == dictionary ? _self.dictionary : dictionary // ignore: cast_nullable_to_non_nullable
as String,meaning: null == meaning ? _self.meaning : meaning // ignore: cast_nullable_to_non_nullable
as String,context: null == context ? _self.context : context // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as NotionStatus,
  ));
}

}


/// @nodoc
@JsonSerializable()

class _InsertRowParams implements InsertRowParams {
  const _InsertRowParams({required this.dictionary, required this.meaning, required this.context, this.status = NotionStatus.todo});
  factory _InsertRowParams.fromJson(Map<String, dynamic> json) => _$InsertRowParamsFromJson(json);

@override final  String dictionary;
@override final  String meaning;
@override final  String context;
@override@JsonKey() final  NotionStatus status;

/// Create a copy of InsertRowParams
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InsertRowParamsCopyWith<_InsertRowParams> get copyWith => __$InsertRowParamsCopyWithImpl<_InsertRowParams>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$InsertRowParamsToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _InsertRowParams&&(identical(other.dictionary, dictionary) || other.dictionary == dictionary)&&(identical(other.meaning, meaning) || other.meaning == meaning)&&(identical(other.context, context) || other.context == context)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,dictionary,meaning,context,status);

@override
String toString() {
  return 'InsertRowParams(dictionary: $dictionary, meaning: $meaning, context: $context, status: $status)';
}


}

/// @nodoc
abstract mixin class _$InsertRowParamsCopyWith<$Res> implements $InsertRowParamsCopyWith<$Res> {
  factory _$InsertRowParamsCopyWith(_InsertRowParams value, $Res Function(_InsertRowParams) _then) = __$InsertRowParamsCopyWithImpl;
@override @useResult
$Res call({
 String dictionary, String meaning, String context, NotionStatus status
});




}
/// @nodoc
class __$InsertRowParamsCopyWithImpl<$Res>
    implements _$InsertRowParamsCopyWith<$Res> {
  __$InsertRowParamsCopyWithImpl(this._self, this._then);

  final _InsertRowParams _self;
  final $Res Function(_InsertRowParams) _then;

/// Create a copy of InsertRowParams
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? dictionary = null,Object? meaning = null,Object? context = null,Object? status = null,}) {
  return _then(_InsertRowParams(
dictionary: null == dictionary ? _self.dictionary : dictionary // ignore: cast_nullable_to_non_nullable
as String,meaning: null == meaning ? _self.meaning : meaning // ignore: cast_nullable_to_non_nullable
as String,context: null == context ? _self.context : context // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as NotionStatus,
  ));
}


}

// dart format on
