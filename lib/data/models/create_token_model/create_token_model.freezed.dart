// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_token_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CreateTokenModel {

 String get accessToken; String get botId; String? get duplicatedTemplateId; NotionOwner get owner; String get workspaceIcon; String get workspaceId; String get workspaceName;
/// Create a copy of CreateTokenModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateTokenModelCopyWith<CreateTokenModel> get copyWith => _$CreateTokenModelCopyWithImpl<CreateTokenModel>(this as CreateTokenModel, _$identity);

  /// Serializes this CreateTokenModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateTokenModel&&(identical(other.accessToken, accessToken) || other.accessToken == accessToken)&&(identical(other.botId, botId) || other.botId == botId)&&(identical(other.duplicatedTemplateId, duplicatedTemplateId) || other.duplicatedTemplateId == duplicatedTemplateId)&&(identical(other.owner, owner) || other.owner == owner)&&(identical(other.workspaceIcon, workspaceIcon) || other.workspaceIcon == workspaceIcon)&&(identical(other.workspaceId, workspaceId) || other.workspaceId == workspaceId)&&(identical(other.workspaceName, workspaceName) || other.workspaceName == workspaceName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,accessToken,botId,duplicatedTemplateId,owner,workspaceIcon,workspaceId,workspaceName);

@override
String toString() {
  return 'CreateTokenModel(accessToken: $accessToken, botId: $botId, duplicatedTemplateId: $duplicatedTemplateId, owner: $owner, workspaceIcon: $workspaceIcon, workspaceId: $workspaceId, workspaceName: $workspaceName)';
}


}

/// @nodoc
abstract mixin class $CreateTokenModelCopyWith<$Res>  {
  factory $CreateTokenModelCopyWith(CreateTokenModel value, $Res Function(CreateTokenModel) _then) = _$CreateTokenModelCopyWithImpl;
@useResult
$Res call({
 String accessToken, String botId, String? duplicatedTemplateId, NotionOwner owner, String workspaceIcon, String workspaceId, String workspaceName
});


$NotionOwnerCopyWith<$Res> get owner;

}
/// @nodoc
class _$CreateTokenModelCopyWithImpl<$Res>
    implements $CreateTokenModelCopyWith<$Res> {
  _$CreateTokenModelCopyWithImpl(this._self, this._then);

  final CreateTokenModel _self;
  final $Res Function(CreateTokenModel) _then;

/// Create a copy of CreateTokenModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? accessToken = null,Object? botId = null,Object? duplicatedTemplateId = freezed,Object? owner = null,Object? workspaceIcon = null,Object? workspaceId = null,Object? workspaceName = null,}) {
  return _then(_self.copyWith(
accessToken: null == accessToken ? _self.accessToken : accessToken // ignore: cast_nullable_to_non_nullable
as String,botId: null == botId ? _self.botId : botId // ignore: cast_nullable_to_non_nullable
as String,duplicatedTemplateId: freezed == duplicatedTemplateId ? _self.duplicatedTemplateId : duplicatedTemplateId // ignore: cast_nullable_to_non_nullable
as String?,owner: null == owner ? _self.owner : owner // ignore: cast_nullable_to_non_nullable
as NotionOwner,workspaceIcon: null == workspaceIcon ? _self.workspaceIcon : workspaceIcon // ignore: cast_nullable_to_non_nullable
as String,workspaceId: null == workspaceId ? _self.workspaceId : workspaceId // ignore: cast_nullable_to_non_nullable
as String,workspaceName: null == workspaceName ? _self.workspaceName : workspaceName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}
/// Create a copy of CreateTokenModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NotionOwnerCopyWith<$Res> get owner {
  
  return $NotionOwnerCopyWith<$Res>(_self.owner, (value) {
    return _then(_self.copyWith(owner: value));
  });
}
}


/// @nodoc
@JsonSerializable()

class _CreateTokenModel implements CreateTokenModel {
  const _CreateTokenModel({required this.accessToken, required this.botId, this.duplicatedTemplateId, required this.owner, required this.workspaceIcon, required this.workspaceId, required this.workspaceName});
  factory _CreateTokenModel.fromJson(Map<String, dynamic> json) => _$CreateTokenModelFromJson(json);

@override final  String accessToken;
@override final  String botId;
@override final  String? duplicatedTemplateId;
@override final  NotionOwner owner;
@override final  String workspaceIcon;
@override final  String workspaceId;
@override final  String workspaceName;

/// Create a copy of CreateTokenModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateTokenModelCopyWith<_CreateTokenModel> get copyWith => __$CreateTokenModelCopyWithImpl<_CreateTokenModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CreateTokenModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateTokenModel&&(identical(other.accessToken, accessToken) || other.accessToken == accessToken)&&(identical(other.botId, botId) || other.botId == botId)&&(identical(other.duplicatedTemplateId, duplicatedTemplateId) || other.duplicatedTemplateId == duplicatedTemplateId)&&(identical(other.owner, owner) || other.owner == owner)&&(identical(other.workspaceIcon, workspaceIcon) || other.workspaceIcon == workspaceIcon)&&(identical(other.workspaceId, workspaceId) || other.workspaceId == workspaceId)&&(identical(other.workspaceName, workspaceName) || other.workspaceName == workspaceName));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,accessToken,botId,duplicatedTemplateId,owner,workspaceIcon,workspaceId,workspaceName);

@override
String toString() {
  return 'CreateTokenModel(accessToken: $accessToken, botId: $botId, duplicatedTemplateId: $duplicatedTemplateId, owner: $owner, workspaceIcon: $workspaceIcon, workspaceId: $workspaceId, workspaceName: $workspaceName)';
}


}

/// @nodoc
abstract mixin class _$CreateTokenModelCopyWith<$Res> implements $CreateTokenModelCopyWith<$Res> {
  factory _$CreateTokenModelCopyWith(_CreateTokenModel value, $Res Function(_CreateTokenModel) _then) = __$CreateTokenModelCopyWithImpl;
@override @useResult
$Res call({
 String accessToken, String botId, String? duplicatedTemplateId, NotionOwner owner, String workspaceIcon, String workspaceId, String workspaceName
});


@override $NotionOwnerCopyWith<$Res> get owner;

}
/// @nodoc
class __$CreateTokenModelCopyWithImpl<$Res>
    implements _$CreateTokenModelCopyWith<$Res> {
  __$CreateTokenModelCopyWithImpl(this._self, this._then);

  final _CreateTokenModel _self;
  final $Res Function(_CreateTokenModel) _then;

/// Create a copy of CreateTokenModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? accessToken = null,Object? botId = null,Object? duplicatedTemplateId = freezed,Object? owner = null,Object? workspaceIcon = null,Object? workspaceId = null,Object? workspaceName = null,}) {
  return _then(_CreateTokenModel(
accessToken: null == accessToken ? _self.accessToken : accessToken // ignore: cast_nullable_to_non_nullable
as String,botId: null == botId ? _self.botId : botId // ignore: cast_nullable_to_non_nullable
as String,duplicatedTemplateId: freezed == duplicatedTemplateId ? _self.duplicatedTemplateId : duplicatedTemplateId // ignore: cast_nullable_to_non_nullable
as String?,owner: null == owner ? _self.owner : owner // ignore: cast_nullable_to_non_nullable
as NotionOwner,workspaceIcon: null == workspaceIcon ? _self.workspaceIcon : workspaceIcon // ignore: cast_nullable_to_non_nullable
as String,workspaceId: null == workspaceId ? _self.workspaceId : workspaceId // ignore: cast_nullable_to_non_nullable
as String,workspaceName: null == workspaceName ? _self.workspaceName : workspaceName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

/// Create a copy of CreateTokenModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NotionOwnerCopyWith<$Res> get owner {
  
  return $NotionOwnerCopyWith<$Res>(_self.owner, (value) {
    return _then(_self.copyWith(owner: value));
  });
}
}


/// @nodoc
mixin _$NotionOwner {

 bool get workspace;
/// Create a copy of NotionOwner
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotionOwnerCopyWith<NotionOwner> get copyWith => _$NotionOwnerCopyWithImpl<NotionOwner>(this as NotionOwner, _$identity);

  /// Serializes this NotionOwner to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NotionOwner&&(identical(other.workspace, workspace) || other.workspace == workspace));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,workspace);

@override
String toString() {
  return 'NotionOwner(workspace: $workspace)';
}


}

/// @nodoc
abstract mixin class $NotionOwnerCopyWith<$Res>  {
  factory $NotionOwnerCopyWith(NotionOwner value, $Res Function(NotionOwner) _then) = _$NotionOwnerCopyWithImpl;
@useResult
$Res call({
 bool workspace
});




}
/// @nodoc
class _$NotionOwnerCopyWithImpl<$Res>
    implements $NotionOwnerCopyWith<$Res> {
  _$NotionOwnerCopyWithImpl(this._self, this._then);

  final NotionOwner _self;
  final $Res Function(NotionOwner) _then;

/// Create a copy of NotionOwner
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? workspace = null,}) {
  return _then(_self.copyWith(
workspace: null == workspace ? _self.workspace : workspace // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// @nodoc
@JsonSerializable()

class _NotionOwner implements NotionOwner {
  const _NotionOwner({required this.workspace});
  factory _NotionOwner.fromJson(Map<String, dynamic> json) => _$NotionOwnerFromJson(json);

@override final  bool workspace;

/// Create a copy of NotionOwner
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NotionOwnerCopyWith<_NotionOwner> get copyWith => __$NotionOwnerCopyWithImpl<_NotionOwner>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NotionOwnerToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NotionOwner&&(identical(other.workspace, workspace) || other.workspace == workspace));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,workspace);

@override
String toString() {
  return 'NotionOwner(workspace: $workspace)';
}


}

/// @nodoc
abstract mixin class _$NotionOwnerCopyWith<$Res> implements $NotionOwnerCopyWith<$Res> {
  factory _$NotionOwnerCopyWith(_NotionOwner value, $Res Function(_NotionOwner) _then) = __$NotionOwnerCopyWithImpl;
@override @useResult
$Res call({
 bool workspace
});




}
/// @nodoc
class __$NotionOwnerCopyWithImpl<$Res>
    implements _$NotionOwnerCopyWith<$Res> {
  __$NotionOwnerCopyWithImpl(this._self, this._then);

  final _NotionOwner _self;
  final $Res Function(_NotionOwner) _then;

/// Create a copy of NotionOwner
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? workspace = null,}) {
  return _then(_NotionOwner(
workspace: null == workspace ? _self.workspace : workspace // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$NotionErrorModel {

 String get error; String get errorDescription;
/// Create a copy of NotionErrorModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotionErrorModelCopyWith<NotionErrorModel> get copyWith => _$NotionErrorModelCopyWithImpl<NotionErrorModel>(this as NotionErrorModel, _$identity);

  /// Serializes this NotionErrorModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NotionErrorModel&&(identical(other.error, error) || other.error == error)&&(identical(other.errorDescription, errorDescription) || other.errorDescription == errorDescription));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,error,errorDescription);

@override
String toString() {
  return 'NotionErrorModel(error: $error, errorDescription: $errorDescription)';
}


}

/// @nodoc
abstract mixin class $NotionErrorModelCopyWith<$Res>  {
  factory $NotionErrorModelCopyWith(NotionErrorModel value, $Res Function(NotionErrorModel) _then) = _$NotionErrorModelCopyWithImpl;
@useResult
$Res call({
 String error, String errorDescription
});




}
/// @nodoc
class _$NotionErrorModelCopyWithImpl<$Res>
    implements $NotionErrorModelCopyWith<$Res> {
  _$NotionErrorModelCopyWithImpl(this._self, this._then);

  final NotionErrorModel _self;
  final $Res Function(NotionErrorModel) _then;

/// Create a copy of NotionErrorModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? error = null,Object? errorDescription = null,}) {
  return _then(_self.copyWith(
error: null == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String,errorDescription: null == errorDescription ? _self.errorDescription : errorDescription // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// @nodoc
@JsonSerializable()

class _NotionErrorModel implements NotionErrorModel {
  const _NotionErrorModel({required this.error, required this.errorDescription});
  factory _NotionErrorModel.fromJson(Map<String, dynamic> json) => _$NotionErrorModelFromJson(json);

@override final  String error;
@override final  String errorDescription;

/// Create a copy of NotionErrorModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NotionErrorModelCopyWith<_NotionErrorModel> get copyWith => __$NotionErrorModelCopyWithImpl<_NotionErrorModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NotionErrorModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NotionErrorModel&&(identical(other.error, error) || other.error == error)&&(identical(other.errorDescription, errorDescription) || other.errorDescription == errorDescription));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,error,errorDescription);

@override
String toString() {
  return 'NotionErrorModel(error: $error, errorDescription: $errorDescription)';
}


}

/// @nodoc
abstract mixin class _$NotionErrorModelCopyWith<$Res> implements $NotionErrorModelCopyWith<$Res> {
  factory _$NotionErrorModelCopyWith(_NotionErrorModel value, $Res Function(_NotionErrorModel) _then) = __$NotionErrorModelCopyWithImpl;
@override @useResult
$Res call({
 String error, String errorDescription
});




}
/// @nodoc
class __$NotionErrorModelCopyWithImpl<$Res>
    implements _$NotionErrorModelCopyWith<$Res> {
  __$NotionErrorModelCopyWithImpl(this._self, this._then);

  final _NotionErrorModel _self;
  final $Res Function(_NotionErrorModel) _then;

/// Create a copy of NotionErrorModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? error = null,Object? errorDescription = null,}) {
  return _then(_NotionErrorModel(
error: null == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String,errorDescription: null == errorDescription ? _self.errorDescription : errorDescription // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
