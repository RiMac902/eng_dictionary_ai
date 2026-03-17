// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'translate_with_context_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TranslateWithContextModel {

 String get translated; String get context;
/// Create a copy of TranslateWithContextModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TranslateWithContextModelCopyWith<TranslateWithContextModel> get copyWith => _$TranslateWithContextModelCopyWithImpl<TranslateWithContextModel>(this as TranslateWithContextModel, _$identity);

  /// Serializes this TranslateWithContextModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TranslateWithContextModel&&(identical(other.translated, translated) || other.translated == translated)&&(identical(other.context, context) || other.context == context));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,translated,context);

@override
String toString() {
  return 'TranslateWithContextModel(translated: $translated, context: $context)';
}


}

/// @nodoc
abstract mixin class $TranslateWithContextModelCopyWith<$Res>  {
  factory $TranslateWithContextModelCopyWith(TranslateWithContextModel value, $Res Function(TranslateWithContextModel) _then) = _$TranslateWithContextModelCopyWithImpl;
@useResult
$Res call({
 String translated, String context
});




}
/// @nodoc
class _$TranslateWithContextModelCopyWithImpl<$Res>
    implements $TranslateWithContextModelCopyWith<$Res> {
  _$TranslateWithContextModelCopyWithImpl(this._self, this._then);

  final TranslateWithContextModel _self;
  final $Res Function(TranslateWithContextModel) _then;

/// Create a copy of TranslateWithContextModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? translated = null,Object? context = null,}) {
  return _then(_self.copyWith(
translated: null == translated ? _self.translated : translated // ignore: cast_nullable_to_non_nullable
as String,context: null == context ? _self.context : context // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// @nodoc
@JsonSerializable()

class _TranslateWithContextModel implements TranslateWithContextModel {
  const _TranslateWithContextModel({required this.translated, required this.context});
  factory _TranslateWithContextModel.fromJson(Map<String, dynamic> json) => _$TranslateWithContextModelFromJson(json);

@override final  String translated;
@override final  String context;

/// Create a copy of TranslateWithContextModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TranslateWithContextModelCopyWith<_TranslateWithContextModel> get copyWith => __$TranslateWithContextModelCopyWithImpl<_TranslateWithContextModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TranslateWithContextModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TranslateWithContextModel&&(identical(other.translated, translated) || other.translated == translated)&&(identical(other.context, context) || other.context == context));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,translated,context);

@override
String toString() {
  return 'TranslateWithContextModel(translated: $translated, context: $context)';
}


}

/// @nodoc
abstract mixin class _$TranslateWithContextModelCopyWith<$Res> implements $TranslateWithContextModelCopyWith<$Res> {
  factory _$TranslateWithContextModelCopyWith(_TranslateWithContextModel value, $Res Function(_TranslateWithContextModel) _then) = __$TranslateWithContextModelCopyWithImpl;
@override @useResult
$Res call({
 String translated, String context
});




}
/// @nodoc
class __$TranslateWithContextModelCopyWithImpl<$Res>
    implements _$TranslateWithContextModelCopyWith<$Res> {
  __$TranslateWithContextModelCopyWithImpl(this._self, this._then);

  final _TranslateWithContextModel _self;
  final $Res Function(_TranslateWithContextModel) _then;

/// Create a copy of TranslateWithContextModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? translated = null,Object? context = null,}) {
  return _then(_TranslateWithContextModel(
translated: null == translated ? _self.translated : translated // ignore: cast_nullable_to_non_nullable
as String,context: null == context ? _self.context : context // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
