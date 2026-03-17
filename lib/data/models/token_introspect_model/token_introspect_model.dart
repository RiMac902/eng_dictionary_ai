// lib/data/models/token_introspect_model.dart
import 'package:freezed_annotation/freezed_annotation.dart';

part 'token_introspect_model.freezed.dart';
part 'token_introspect_model.g.dart';

@freezed
abstract class TokenIntrospectModel with _$TokenIntrospectModel {
  const factory TokenIntrospectModel({
    required bool active,
    required String scope,
    required int iat,
  }) = _TokenIntrospectModel;

  factory TokenIntrospectModel.fromJson(Map<String, dynamic> json) => 
      _$TokenIntrospectModelFromJson(json);
}