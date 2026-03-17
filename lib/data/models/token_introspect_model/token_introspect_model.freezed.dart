// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'token_introspect_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TokenIntrospectModel {

 bool get active; String get scope; int get iat;
/// Create a copy of TokenIntrospectModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TokenIntrospectModelCopyWith<TokenIntrospectModel> get copyWith => _$TokenIntrospectModelCopyWithImpl<TokenIntrospectModel>(this as TokenIntrospectModel, _$identity);

  /// Serializes this TokenIntrospectModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TokenIntrospectModel&&(identical(other.active, active) || other.active == active)&&(identical(other.scope, scope) || other.scope == scope)&&(identical(other.iat, iat) || other.iat == iat));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,active,scope,iat);

@override
String toString() {
  return 'TokenIntrospectModel(active: $active, scope: $scope, iat: $iat)';
}


}

/// @nodoc
abstract mixin class $TokenIntrospectModelCopyWith<$Res>  {
  factory $TokenIntrospectModelCopyWith(TokenIntrospectModel value, $Res Function(TokenIntrospectModel) _then) = _$TokenIntrospectModelCopyWithImpl;
@useResult
$Res call({
 bool active, String scope, int iat
});




}
/// @nodoc
class _$TokenIntrospectModelCopyWithImpl<$Res>
    implements $TokenIntrospectModelCopyWith<$Res> {
  _$TokenIntrospectModelCopyWithImpl(this._self, this._then);

  final TokenIntrospectModel _self;
  final $Res Function(TokenIntrospectModel) _then;

/// Create a copy of TokenIntrospectModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? active = null,Object? scope = null,Object? iat = null,}) {
  return _then(_self.copyWith(
active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,scope: null == scope ? _self.scope : scope // ignore: cast_nullable_to_non_nullable
as String,iat: null == iat ? _self.iat : iat // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// @nodoc
@JsonSerializable()

class _TokenIntrospectModel implements TokenIntrospectModel {
  const _TokenIntrospectModel({required this.active, required this.scope, required this.iat});
  factory _TokenIntrospectModel.fromJson(Map<String, dynamic> json) => _$TokenIntrospectModelFromJson(json);

@override final  bool active;
@override final  String scope;
@override final  int iat;

/// Create a copy of TokenIntrospectModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TokenIntrospectModelCopyWith<_TokenIntrospectModel> get copyWith => __$TokenIntrospectModelCopyWithImpl<_TokenIntrospectModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TokenIntrospectModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TokenIntrospectModel&&(identical(other.active, active) || other.active == active)&&(identical(other.scope, scope) || other.scope == scope)&&(identical(other.iat, iat) || other.iat == iat));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,active,scope,iat);

@override
String toString() {
  return 'TokenIntrospectModel(active: $active, scope: $scope, iat: $iat)';
}


}

/// @nodoc
abstract mixin class _$TokenIntrospectModelCopyWith<$Res> implements $TokenIntrospectModelCopyWith<$Res> {
  factory _$TokenIntrospectModelCopyWith(_TokenIntrospectModel value, $Res Function(_TokenIntrospectModel) _then) = __$TokenIntrospectModelCopyWithImpl;
@override @useResult
$Res call({
 bool active, String scope, int iat
});




}
/// @nodoc
class __$TokenIntrospectModelCopyWithImpl<$Res>
    implements _$TokenIntrospectModelCopyWith<$Res> {
  __$TokenIntrospectModelCopyWithImpl(this._self, this._then);

  final _TokenIntrospectModel _self;
  final $Res Function(_TokenIntrospectModel) _then;

/// Create a copy of TokenIntrospectModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? active = null,Object? scope = null,Object? iat = null,}) {
  return _then(_TokenIntrospectModel(
active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,scope: null == scope ? _self.scope : scope // ignore: cast_nullable_to_non_nullable
as String,iat: null == iat ? _self.iat : iat // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
