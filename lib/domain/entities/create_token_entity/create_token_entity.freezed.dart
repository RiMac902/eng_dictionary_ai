// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_token_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CreateTokenEntity {

 String get accessToken; String get botId; String? get duplicatedTemplateId; NotionOwner get owner; String get workspaceIcon; String get workspaceId; String get workspaceName;
/// Create a copy of CreateTokenEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateTokenEntityCopyWith<CreateTokenEntity> get copyWith => _$CreateTokenEntityCopyWithImpl<CreateTokenEntity>(this as CreateTokenEntity, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateTokenEntity&&(identical(other.accessToken, accessToken) || other.accessToken == accessToken)&&(identical(other.botId, botId) || other.botId == botId)&&(identical(other.duplicatedTemplateId, duplicatedTemplateId) || other.duplicatedTemplateId == duplicatedTemplateId)&&(identical(other.owner, owner) || other.owner == owner)&&(identical(other.workspaceIcon, workspaceIcon) || other.workspaceIcon == workspaceIcon)&&(identical(other.workspaceId, workspaceId) || other.workspaceId == workspaceId)&&(identical(other.workspaceName, workspaceName) || other.workspaceName == workspaceName));
}


@override
int get hashCode => Object.hash(runtimeType,accessToken,botId,duplicatedTemplateId,owner,workspaceIcon,workspaceId,workspaceName);

@override
String toString() {
  return 'CreateTokenEntity(accessToken: $accessToken, botId: $botId, duplicatedTemplateId: $duplicatedTemplateId, owner: $owner, workspaceIcon: $workspaceIcon, workspaceId: $workspaceId, workspaceName: $workspaceName)';
}


}

/// @nodoc
abstract mixin class $CreateTokenEntityCopyWith<$Res>  {
  factory $CreateTokenEntityCopyWith(CreateTokenEntity value, $Res Function(CreateTokenEntity) _then) = _$CreateTokenEntityCopyWithImpl;
@useResult
$Res call({
 String accessToken, String botId, String? duplicatedTemplateId, NotionOwner owner, String workspaceIcon, String workspaceId, String workspaceName
});


$NotionOwnerCopyWith<$Res> get owner;

}
/// @nodoc
class _$CreateTokenEntityCopyWithImpl<$Res>
    implements $CreateTokenEntityCopyWith<$Res> {
  _$CreateTokenEntityCopyWithImpl(this._self, this._then);

  final CreateTokenEntity _self;
  final $Res Function(CreateTokenEntity) _then;

/// Create a copy of CreateTokenEntity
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
/// Create a copy of CreateTokenEntity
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


class _CreateTokenEntity implements CreateTokenEntity {
  const _CreateTokenEntity({required this.accessToken, required this.botId, this.duplicatedTemplateId, required this.owner, required this.workspaceIcon, required this.workspaceId, required this.workspaceName});
  

@override final  String accessToken;
@override final  String botId;
@override final  String? duplicatedTemplateId;
@override final  NotionOwner owner;
@override final  String workspaceIcon;
@override final  String workspaceId;
@override final  String workspaceName;

/// Create a copy of CreateTokenEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateTokenEntityCopyWith<_CreateTokenEntity> get copyWith => __$CreateTokenEntityCopyWithImpl<_CreateTokenEntity>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateTokenEntity&&(identical(other.accessToken, accessToken) || other.accessToken == accessToken)&&(identical(other.botId, botId) || other.botId == botId)&&(identical(other.duplicatedTemplateId, duplicatedTemplateId) || other.duplicatedTemplateId == duplicatedTemplateId)&&(identical(other.owner, owner) || other.owner == owner)&&(identical(other.workspaceIcon, workspaceIcon) || other.workspaceIcon == workspaceIcon)&&(identical(other.workspaceId, workspaceId) || other.workspaceId == workspaceId)&&(identical(other.workspaceName, workspaceName) || other.workspaceName == workspaceName));
}


@override
int get hashCode => Object.hash(runtimeType,accessToken,botId,duplicatedTemplateId,owner,workspaceIcon,workspaceId,workspaceName);

@override
String toString() {
  return 'CreateTokenEntity(accessToken: $accessToken, botId: $botId, duplicatedTemplateId: $duplicatedTemplateId, owner: $owner, workspaceIcon: $workspaceIcon, workspaceId: $workspaceId, workspaceName: $workspaceName)';
}


}

/// @nodoc
abstract mixin class _$CreateTokenEntityCopyWith<$Res> implements $CreateTokenEntityCopyWith<$Res> {
  factory _$CreateTokenEntityCopyWith(_CreateTokenEntity value, $Res Function(_CreateTokenEntity) _then) = __$CreateTokenEntityCopyWithImpl;
@override @useResult
$Res call({
 String accessToken, String botId, String? duplicatedTemplateId, NotionOwner owner, String workspaceIcon, String workspaceId, String workspaceName
});


@override $NotionOwnerCopyWith<$Res> get owner;

}
/// @nodoc
class __$CreateTokenEntityCopyWithImpl<$Res>
    implements _$CreateTokenEntityCopyWith<$Res> {
  __$CreateTokenEntityCopyWithImpl(this._self, this._then);

  final _CreateTokenEntity _self;
  final $Res Function(_CreateTokenEntity) _then;

/// Create a copy of CreateTokenEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? accessToken = null,Object? botId = null,Object? duplicatedTemplateId = freezed,Object? owner = null,Object? workspaceIcon = null,Object? workspaceId = null,Object? workspaceName = null,}) {
  return _then(_CreateTokenEntity(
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

/// Create a copy of CreateTokenEntity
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

 String get type; bool get workspace;
/// Create a copy of NotionOwner
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotionOwnerCopyWith<NotionOwner> get copyWith => _$NotionOwnerCopyWithImpl<NotionOwner>(this as NotionOwner, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NotionOwner&&(identical(other.type, type) || other.type == type)&&(identical(other.workspace, workspace) || other.workspace == workspace));
}


@override
int get hashCode => Object.hash(runtimeType,type,workspace);

@override
String toString() {
  return 'NotionOwner(type: $type, workspace: $workspace)';
}


}

/// @nodoc
abstract mixin class $NotionOwnerCopyWith<$Res>  {
  factory $NotionOwnerCopyWith(NotionOwner value, $Res Function(NotionOwner) _then) = _$NotionOwnerCopyWithImpl;
@useResult
$Res call({
 String type, bool workspace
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
@pragma('vm:prefer-inline') @override $Res call({Object? type = null,Object? workspace = null,}) {
  return _then(_self.copyWith(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,workspace: null == workspace ? _self.workspace : workspace // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// @nodoc


class _NotionOwner implements NotionOwner {
  const _NotionOwner({required this.type, required this.workspace});
  

@override final  String type;
@override final  bool workspace;

/// Create a copy of NotionOwner
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NotionOwnerCopyWith<_NotionOwner> get copyWith => __$NotionOwnerCopyWithImpl<_NotionOwner>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NotionOwner&&(identical(other.type, type) || other.type == type)&&(identical(other.workspace, workspace) || other.workspace == workspace));
}


@override
int get hashCode => Object.hash(runtimeType,type,workspace);

@override
String toString() {
  return 'NotionOwner(type: $type, workspace: $workspace)';
}


}

/// @nodoc
abstract mixin class _$NotionOwnerCopyWith<$Res> implements $NotionOwnerCopyWith<$Res> {
  factory _$NotionOwnerCopyWith(_NotionOwner value, $Res Function(_NotionOwner) _then) = __$NotionOwnerCopyWithImpl;
@override @useResult
$Res call({
 String type, bool workspace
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
@override @pragma('vm:prefer-inline') $Res call({Object? type = null,Object? workspace = null,}) {
  return _then(_NotionOwner(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,workspace: null == workspace ? _self.workspace : workspace // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$NotionErrorEntity {

 String get error; String get errorDescription;
/// Create a copy of NotionErrorEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotionErrorEntityCopyWith<NotionErrorEntity> get copyWith => _$NotionErrorEntityCopyWithImpl<NotionErrorEntity>(this as NotionErrorEntity, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NotionErrorEntity&&(identical(other.error, error) || other.error == error)&&(identical(other.errorDescription, errorDescription) || other.errorDescription == errorDescription));
}


@override
int get hashCode => Object.hash(runtimeType,error,errorDescription);

@override
String toString() {
  return 'NotionErrorEntity(error: $error, errorDescription: $errorDescription)';
}


}

/// @nodoc
abstract mixin class $NotionErrorEntityCopyWith<$Res>  {
  factory $NotionErrorEntityCopyWith(NotionErrorEntity value, $Res Function(NotionErrorEntity) _then) = _$NotionErrorEntityCopyWithImpl;
@useResult
$Res call({
 String error, String errorDescription
});




}
/// @nodoc
class _$NotionErrorEntityCopyWithImpl<$Res>
    implements $NotionErrorEntityCopyWith<$Res> {
  _$NotionErrorEntityCopyWithImpl(this._self, this._then);

  final NotionErrorEntity _self;
  final $Res Function(NotionErrorEntity) _then;

/// Create a copy of NotionErrorEntity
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


class _NotionErrorEntity implements NotionErrorEntity {
  const _NotionErrorEntity({required this.error, required this.errorDescription});
  

@override final  String error;
@override final  String errorDescription;

/// Create a copy of NotionErrorEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NotionErrorEntityCopyWith<_NotionErrorEntity> get copyWith => __$NotionErrorEntityCopyWithImpl<_NotionErrorEntity>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NotionErrorEntity&&(identical(other.error, error) || other.error == error)&&(identical(other.errorDescription, errorDescription) || other.errorDescription == errorDescription));
}


@override
int get hashCode => Object.hash(runtimeType,error,errorDescription);

@override
String toString() {
  return 'NotionErrorEntity(error: $error, errorDescription: $errorDescription)';
}


}

/// @nodoc
abstract mixin class _$NotionErrorEntityCopyWith<$Res> implements $NotionErrorEntityCopyWith<$Res> {
  factory _$NotionErrorEntityCopyWith(_NotionErrorEntity value, $Res Function(_NotionErrorEntity) _then) = __$NotionErrorEntityCopyWithImpl;
@override @useResult
$Res call({
 String error, String errorDescription
});




}
/// @nodoc
class __$NotionErrorEntityCopyWithImpl<$Res>
    implements _$NotionErrorEntityCopyWith<$Res> {
  __$NotionErrorEntityCopyWithImpl(this._self, this._then);

  final _NotionErrorEntity _self;
  final $Res Function(_NotionErrorEntity) _then;

/// Create a copy of NotionErrorEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? error = null,Object? errorDescription = null,}) {
  return _then(_NotionErrorEntity(
error: null == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String,errorDescription: null == errorDescription ? _self.errorDescription : errorDescription // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
