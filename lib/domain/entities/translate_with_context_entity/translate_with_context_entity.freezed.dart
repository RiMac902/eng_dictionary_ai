// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'translate_with_context_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TranslateWithContextEntity {

 String get meaning; String get context;
/// Create a copy of TranslateWithContextEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TranslateWithContextEntityCopyWith<TranslateWithContextEntity> get copyWith => _$TranslateWithContextEntityCopyWithImpl<TranslateWithContextEntity>(this as TranslateWithContextEntity, _$identity);

  /// Serializes this TranslateWithContextEntity to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TranslateWithContextEntity&&(identical(other.meaning, meaning) || other.meaning == meaning)&&(identical(other.context, context) || other.context == context));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,meaning,context);

@override
String toString() {
  return 'TranslateWithContextEntity(meaning: $meaning, context: $context)';
}


}

/// @nodoc
abstract mixin class $TranslateWithContextEntityCopyWith<$Res>  {
  factory $TranslateWithContextEntityCopyWith(TranslateWithContextEntity value, $Res Function(TranslateWithContextEntity) _then) = _$TranslateWithContextEntityCopyWithImpl;
@useResult
$Res call({
 String meaning, String context
});




}
/// @nodoc
class _$TranslateWithContextEntityCopyWithImpl<$Res>
    implements $TranslateWithContextEntityCopyWith<$Res> {
  _$TranslateWithContextEntityCopyWithImpl(this._self, this._then);

  final TranslateWithContextEntity _self;
  final $Res Function(TranslateWithContextEntity) _then;

/// Create a copy of TranslateWithContextEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? meaning = null,Object? context = null,}) {
  return _then(_self.copyWith(
meaning: null == meaning ? _self.meaning : meaning // ignore: cast_nullable_to_non_nullable
as String,context: null == context ? _self.context : context // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// @nodoc
@JsonSerializable()

class _TranslateWithContextEntity implements TranslateWithContextEntity {
  const _TranslateWithContextEntity({required this.meaning, required this.context});
  factory _TranslateWithContextEntity.fromJson(Map<String, dynamic> json) => _$TranslateWithContextEntityFromJson(json);

@override final  String meaning;
@override final  String context;

/// Create a copy of TranslateWithContextEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TranslateWithContextEntityCopyWith<_TranslateWithContextEntity> get copyWith => __$TranslateWithContextEntityCopyWithImpl<_TranslateWithContextEntity>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TranslateWithContextEntityToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TranslateWithContextEntity&&(identical(other.meaning, meaning) || other.meaning == meaning)&&(identical(other.context, context) || other.context == context));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,meaning,context);

@override
String toString() {
  return 'TranslateWithContextEntity(meaning: $meaning, context: $context)';
}


}

/// @nodoc
abstract mixin class _$TranslateWithContextEntityCopyWith<$Res> implements $TranslateWithContextEntityCopyWith<$Res> {
  factory _$TranslateWithContextEntityCopyWith(_TranslateWithContextEntity value, $Res Function(_TranslateWithContextEntity) _then) = __$TranslateWithContextEntityCopyWithImpl;
@override @useResult
$Res call({
 String meaning, String context
});




}
/// @nodoc
class __$TranslateWithContextEntityCopyWithImpl<$Res>
    implements _$TranslateWithContextEntityCopyWith<$Res> {
  __$TranslateWithContextEntityCopyWithImpl(this._self, this._then);

  final _TranslateWithContextEntity _self;
  final $Res Function(_TranslateWithContextEntity) _then;

/// Create a copy of TranslateWithContextEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? meaning = null,Object? context = null,}) {
  return _then(_TranslateWithContextEntity(
meaning: null == meaning ? _self.meaning : meaning // ignore: cast_nullable_to_non_nullable
as String,context: null == context ? _self.context : context // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
