// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'token_introspect_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TokenIntrospectModel _$TokenIntrospectModelFromJson(
  Map<String, dynamic> json,
) => _TokenIntrospectModel(
  active: json['active'] as bool,
  scope: json['scope'] as String,
  iat: (json['iat'] as num).toInt(),
);

Map<String, dynamic> _$TokenIntrospectModelToJson(
  _TokenIntrospectModel instance,
) => <String, dynamic>{
  'active': instance.active,
  'scope': instance.scope,
  'iat': instance.iat,
};
