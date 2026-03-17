// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'failures.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Failure {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Failure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'Failure()';
}


}

/// @nodoc
class $FailureCopyWith<$Res>  {
$FailureCopyWith(Failure _, $Res Function(Failure) __);
}


/// @nodoc


class ServerFailure implements Failure {
  const ServerFailure();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ServerFailure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'Failure.serverError()';
}


}




/// @nodoc


class NotionApiFailure implements Failure {
  const NotionApiFailure(this.error);
  

 final  String error;

/// Create a copy of Failure
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotionApiFailureCopyWith<NotionApiFailure> get copyWith => _$NotionApiFailureCopyWithImpl<NotionApiFailure>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NotionApiFailure&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,error);

@override
String toString() {
  return 'Failure.notionApiError(error: $error)';
}


}

/// @nodoc
abstract mixin class $NotionApiFailureCopyWith<$Res> implements $FailureCopyWith<$Res> {
  factory $NotionApiFailureCopyWith(NotionApiFailure value, $Res Function(NotionApiFailure) _then) = _$NotionApiFailureCopyWithImpl;
@useResult
$Res call({
 String error
});




}
/// @nodoc
class _$NotionApiFailureCopyWithImpl<$Res>
    implements $NotionApiFailureCopyWith<$Res> {
  _$NotionApiFailureCopyWithImpl(this._self, this._then);

  final NotionApiFailure _self;
  final $Res Function(NotionApiFailure) _then;

/// Create a copy of Failure
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? error = null,}) {
  return _then(NotionApiFailure(
null == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class AiFailure implements Failure {
  const AiFailure(this.message);
  

 final  String message;

/// Create a copy of Failure
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AiFailureCopyWith<AiFailure> get copyWith => _$AiFailureCopyWithImpl<AiFailure>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AiFailure&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'Failure.aiError(message: $message)';
}


}

/// @nodoc
abstract mixin class $AiFailureCopyWith<$Res> implements $FailureCopyWith<$Res> {
  factory $AiFailureCopyWith(AiFailure value, $Res Function(AiFailure) _then) = _$AiFailureCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$AiFailureCopyWithImpl<$Res>
    implements $AiFailureCopyWith<$Res> {
  _$AiFailureCopyWithImpl(this._self, this._then);

  final AiFailure _self;
  final $Res Function(AiFailure) _then;

/// Create a copy of Failure
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(AiFailure(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
