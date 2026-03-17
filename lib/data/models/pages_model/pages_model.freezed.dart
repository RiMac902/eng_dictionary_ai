// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pages_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$InsertPagesResponseModel {

 String get object; String get id;@JsonKey(name: 'created_time') String get createdTime;@JsonKey(name: 'last_edited_time') String get lastEditedTime;@JsonKey(name: 'created_by') Map<String, dynamic> get createdBy;@JsonKey(name: 'last_edited_by') Map<String, dynamic> get lastEditedBy; dynamic get cover; dynamic get icon; ParentModel get parent; bool get archived;@JsonKey(name: 'in_trash') bool get inTrash; PropertiesModel get properties; String get url;@JsonKey(name: 'public_url') String? get publicUrl;@JsonKey(name: 'request_id') String? get requestId;
/// Create a copy of InsertPagesResponseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InsertPagesResponseModelCopyWith<InsertPagesResponseModel> get copyWith => _$InsertPagesResponseModelCopyWithImpl<InsertPagesResponseModel>(this as InsertPagesResponseModel, _$identity);

  /// Serializes this InsertPagesResponseModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InsertPagesResponseModel&&(identical(other.object, object) || other.object == object)&&(identical(other.id, id) || other.id == id)&&(identical(other.createdTime, createdTime) || other.createdTime == createdTime)&&(identical(other.lastEditedTime, lastEditedTime) || other.lastEditedTime == lastEditedTime)&&const DeepCollectionEquality().equals(other.createdBy, createdBy)&&const DeepCollectionEquality().equals(other.lastEditedBy, lastEditedBy)&&const DeepCollectionEquality().equals(other.cover, cover)&&const DeepCollectionEquality().equals(other.icon, icon)&&(identical(other.parent, parent) || other.parent == parent)&&(identical(other.archived, archived) || other.archived == archived)&&(identical(other.inTrash, inTrash) || other.inTrash == inTrash)&&(identical(other.properties, properties) || other.properties == properties)&&(identical(other.url, url) || other.url == url)&&(identical(other.publicUrl, publicUrl) || other.publicUrl == publicUrl)&&(identical(other.requestId, requestId) || other.requestId == requestId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,object,id,createdTime,lastEditedTime,const DeepCollectionEquality().hash(createdBy),const DeepCollectionEquality().hash(lastEditedBy),const DeepCollectionEquality().hash(cover),const DeepCollectionEquality().hash(icon),parent,archived,inTrash,properties,url,publicUrl,requestId);

@override
String toString() {
  return 'InsertPagesResponseModel(object: $object, id: $id, createdTime: $createdTime, lastEditedTime: $lastEditedTime, createdBy: $createdBy, lastEditedBy: $lastEditedBy, cover: $cover, icon: $icon, parent: $parent, archived: $archived, inTrash: $inTrash, properties: $properties, url: $url, publicUrl: $publicUrl, requestId: $requestId)';
}


}

/// @nodoc
abstract mixin class $InsertPagesResponseModelCopyWith<$Res>  {
  factory $InsertPagesResponseModelCopyWith(InsertPagesResponseModel value, $Res Function(InsertPagesResponseModel) _then) = _$InsertPagesResponseModelCopyWithImpl;
@useResult
$Res call({
 String object, String id,@JsonKey(name: 'created_time') String createdTime,@JsonKey(name: 'last_edited_time') String lastEditedTime,@JsonKey(name: 'created_by') Map<String, dynamic> createdBy,@JsonKey(name: 'last_edited_by') Map<String, dynamic> lastEditedBy, dynamic cover, dynamic icon, ParentModel parent, bool archived,@JsonKey(name: 'in_trash') bool inTrash, PropertiesModel properties, String url,@JsonKey(name: 'public_url') String? publicUrl,@JsonKey(name: 'request_id') String? requestId
});


$ParentModelCopyWith<$Res> get parent;$PropertiesModelCopyWith<$Res> get properties;

}
/// @nodoc
class _$InsertPagesResponseModelCopyWithImpl<$Res>
    implements $InsertPagesResponseModelCopyWith<$Res> {
  _$InsertPagesResponseModelCopyWithImpl(this._self, this._then);

  final InsertPagesResponseModel _self;
  final $Res Function(InsertPagesResponseModel) _then;

/// Create a copy of InsertPagesResponseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? object = null,Object? id = null,Object? createdTime = null,Object? lastEditedTime = null,Object? createdBy = null,Object? lastEditedBy = null,Object? cover = freezed,Object? icon = freezed,Object? parent = null,Object? archived = null,Object? inTrash = null,Object? properties = null,Object? url = null,Object? publicUrl = freezed,Object? requestId = freezed,}) {
  return _then(_self.copyWith(
object: null == object ? _self.object : object // ignore: cast_nullable_to_non_nullable
as String,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,createdTime: null == createdTime ? _self.createdTime : createdTime // ignore: cast_nullable_to_non_nullable
as String,lastEditedTime: null == lastEditedTime ? _self.lastEditedTime : lastEditedTime // ignore: cast_nullable_to_non_nullable
as String,createdBy: null == createdBy ? _self.createdBy : createdBy // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,lastEditedBy: null == lastEditedBy ? _self.lastEditedBy : lastEditedBy // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,cover: freezed == cover ? _self.cover : cover // ignore: cast_nullable_to_non_nullable
as dynamic,icon: freezed == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as dynamic,parent: null == parent ? _self.parent : parent // ignore: cast_nullable_to_non_nullable
as ParentModel,archived: null == archived ? _self.archived : archived // ignore: cast_nullable_to_non_nullable
as bool,inTrash: null == inTrash ? _self.inTrash : inTrash // ignore: cast_nullable_to_non_nullable
as bool,properties: null == properties ? _self.properties : properties // ignore: cast_nullable_to_non_nullable
as PropertiesModel,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,publicUrl: freezed == publicUrl ? _self.publicUrl : publicUrl // ignore: cast_nullable_to_non_nullable
as String?,requestId: freezed == requestId ? _self.requestId : requestId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of InsertPagesResponseModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ParentModelCopyWith<$Res> get parent {
  
  return $ParentModelCopyWith<$Res>(_self.parent, (value) {
    return _then(_self.copyWith(parent: value));
  });
}/// Create a copy of InsertPagesResponseModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PropertiesModelCopyWith<$Res> get properties {
  
  return $PropertiesModelCopyWith<$Res>(_self.properties, (value) {
    return _then(_self.copyWith(properties: value));
  });
}
}


/// @nodoc
@JsonSerializable()

class _InsertPagesResponseModel implements InsertPagesResponseModel {
  const _InsertPagesResponseModel({required this.object, required this.id, @JsonKey(name: 'created_time') required this.createdTime, @JsonKey(name: 'last_edited_time') required this.lastEditedTime, @JsonKey(name: 'created_by') required final  Map<String, dynamic> createdBy, @JsonKey(name: 'last_edited_by') required final  Map<String, dynamic> lastEditedBy, this.cover, this.icon, required this.parent, required this.archived, @JsonKey(name: 'in_trash') required this.inTrash, required this.properties, required this.url, @JsonKey(name: 'public_url') this.publicUrl, @JsonKey(name: 'request_id') this.requestId}): _createdBy = createdBy,_lastEditedBy = lastEditedBy;
  factory _InsertPagesResponseModel.fromJson(Map<String, dynamic> json) => _$InsertPagesResponseModelFromJson(json);

@override final  String object;
@override final  String id;
@override@JsonKey(name: 'created_time') final  String createdTime;
@override@JsonKey(name: 'last_edited_time') final  String lastEditedTime;
 final  Map<String, dynamic> _createdBy;
@override@JsonKey(name: 'created_by') Map<String, dynamic> get createdBy {
  if (_createdBy is EqualUnmodifiableMapView) return _createdBy;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_createdBy);
}

 final  Map<String, dynamic> _lastEditedBy;
@override@JsonKey(name: 'last_edited_by') Map<String, dynamic> get lastEditedBy {
  if (_lastEditedBy is EqualUnmodifiableMapView) return _lastEditedBy;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_lastEditedBy);
}

@override final  dynamic cover;
@override final  dynamic icon;
@override final  ParentModel parent;
@override final  bool archived;
@override@JsonKey(name: 'in_trash') final  bool inTrash;
@override final  PropertiesModel properties;
@override final  String url;
@override@JsonKey(name: 'public_url') final  String? publicUrl;
@override@JsonKey(name: 'request_id') final  String? requestId;

/// Create a copy of InsertPagesResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InsertPagesResponseModelCopyWith<_InsertPagesResponseModel> get copyWith => __$InsertPagesResponseModelCopyWithImpl<_InsertPagesResponseModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$InsertPagesResponseModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _InsertPagesResponseModel&&(identical(other.object, object) || other.object == object)&&(identical(other.id, id) || other.id == id)&&(identical(other.createdTime, createdTime) || other.createdTime == createdTime)&&(identical(other.lastEditedTime, lastEditedTime) || other.lastEditedTime == lastEditedTime)&&const DeepCollectionEquality().equals(other._createdBy, _createdBy)&&const DeepCollectionEquality().equals(other._lastEditedBy, _lastEditedBy)&&const DeepCollectionEquality().equals(other.cover, cover)&&const DeepCollectionEquality().equals(other.icon, icon)&&(identical(other.parent, parent) || other.parent == parent)&&(identical(other.archived, archived) || other.archived == archived)&&(identical(other.inTrash, inTrash) || other.inTrash == inTrash)&&(identical(other.properties, properties) || other.properties == properties)&&(identical(other.url, url) || other.url == url)&&(identical(other.publicUrl, publicUrl) || other.publicUrl == publicUrl)&&(identical(other.requestId, requestId) || other.requestId == requestId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,object,id,createdTime,lastEditedTime,const DeepCollectionEquality().hash(_createdBy),const DeepCollectionEquality().hash(_lastEditedBy),const DeepCollectionEquality().hash(cover),const DeepCollectionEquality().hash(icon),parent,archived,inTrash,properties,url,publicUrl,requestId);

@override
String toString() {
  return 'InsertPagesResponseModel(object: $object, id: $id, createdTime: $createdTime, lastEditedTime: $lastEditedTime, createdBy: $createdBy, lastEditedBy: $lastEditedBy, cover: $cover, icon: $icon, parent: $parent, archived: $archived, inTrash: $inTrash, properties: $properties, url: $url, publicUrl: $publicUrl, requestId: $requestId)';
}


}

/// @nodoc
abstract mixin class _$InsertPagesResponseModelCopyWith<$Res> implements $InsertPagesResponseModelCopyWith<$Res> {
  factory _$InsertPagesResponseModelCopyWith(_InsertPagesResponseModel value, $Res Function(_InsertPagesResponseModel) _then) = __$InsertPagesResponseModelCopyWithImpl;
@override @useResult
$Res call({
 String object, String id,@JsonKey(name: 'created_time') String createdTime,@JsonKey(name: 'last_edited_time') String lastEditedTime,@JsonKey(name: 'created_by') Map<String, dynamic> createdBy,@JsonKey(name: 'last_edited_by') Map<String, dynamic> lastEditedBy, dynamic cover, dynamic icon, ParentModel parent, bool archived,@JsonKey(name: 'in_trash') bool inTrash, PropertiesModel properties, String url,@JsonKey(name: 'public_url') String? publicUrl,@JsonKey(name: 'request_id') String? requestId
});


@override $ParentModelCopyWith<$Res> get parent;@override $PropertiesModelCopyWith<$Res> get properties;

}
/// @nodoc
class __$InsertPagesResponseModelCopyWithImpl<$Res>
    implements _$InsertPagesResponseModelCopyWith<$Res> {
  __$InsertPagesResponseModelCopyWithImpl(this._self, this._then);

  final _InsertPagesResponseModel _self;
  final $Res Function(_InsertPagesResponseModel) _then;

/// Create a copy of InsertPagesResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? object = null,Object? id = null,Object? createdTime = null,Object? lastEditedTime = null,Object? createdBy = null,Object? lastEditedBy = null,Object? cover = freezed,Object? icon = freezed,Object? parent = null,Object? archived = null,Object? inTrash = null,Object? properties = null,Object? url = null,Object? publicUrl = freezed,Object? requestId = freezed,}) {
  return _then(_InsertPagesResponseModel(
object: null == object ? _self.object : object // ignore: cast_nullable_to_non_nullable
as String,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,createdTime: null == createdTime ? _self.createdTime : createdTime // ignore: cast_nullable_to_non_nullable
as String,lastEditedTime: null == lastEditedTime ? _self.lastEditedTime : lastEditedTime // ignore: cast_nullable_to_non_nullable
as String,createdBy: null == createdBy ? _self._createdBy : createdBy // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,lastEditedBy: null == lastEditedBy ? _self._lastEditedBy : lastEditedBy // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,cover: freezed == cover ? _self.cover : cover // ignore: cast_nullable_to_non_nullable
as dynamic,icon: freezed == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as dynamic,parent: null == parent ? _self.parent : parent // ignore: cast_nullable_to_non_nullable
as ParentModel,archived: null == archived ? _self.archived : archived // ignore: cast_nullable_to_non_nullable
as bool,inTrash: null == inTrash ? _self.inTrash : inTrash // ignore: cast_nullable_to_non_nullable
as bool,properties: null == properties ? _self.properties : properties // ignore: cast_nullable_to_non_nullable
as PropertiesModel,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,publicUrl: freezed == publicUrl ? _self.publicUrl : publicUrl // ignore: cast_nullable_to_non_nullable
as String?,requestId: freezed == requestId ? _self.requestId : requestId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of InsertPagesResponseModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ParentModelCopyWith<$Res> get parent {
  
  return $ParentModelCopyWith<$Res>(_self.parent, (value) {
    return _then(_self.copyWith(parent: value));
  });
}/// Create a copy of InsertPagesResponseModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PropertiesModelCopyWith<$Res> get properties {
  
  return $PropertiesModelCopyWith<$Res>(_self.properties, (value) {
    return _then(_self.copyWith(properties: value));
  });
}
}


/// @nodoc
mixin _$UserRefModel {

 String get object; String get id;
/// Create a copy of UserRefModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserRefModelCopyWith<UserRefModel> get copyWith => _$UserRefModelCopyWithImpl<UserRefModel>(this as UserRefModel, _$identity);

  /// Serializes this UserRefModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserRefModel&&(identical(other.object, object) || other.object == object)&&(identical(other.id, id) || other.id == id));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,object,id);

@override
String toString() {
  return 'UserRefModel(object: $object, id: $id)';
}


}

/// @nodoc
abstract mixin class $UserRefModelCopyWith<$Res>  {
  factory $UserRefModelCopyWith(UserRefModel value, $Res Function(UserRefModel) _then) = _$UserRefModelCopyWithImpl;
@useResult
$Res call({
 String object, String id
});




}
/// @nodoc
class _$UserRefModelCopyWithImpl<$Res>
    implements $UserRefModelCopyWith<$Res> {
  _$UserRefModelCopyWithImpl(this._self, this._then);

  final UserRefModel _self;
  final $Res Function(UserRefModel) _then;

/// Create a copy of UserRefModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? object = null,Object? id = null,}) {
  return _then(_self.copyWith(
object: null == object ? _self.object : object // ignore: cast_nullable_to_non_nullable
as String,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// @nodoc
@JsonSerializable()

class _UserRefModel implements UserRefModel {
  const _UserRefModel({required this.object, required this.id});
  factory _UserRefModel.fromJson(Map<String, dynamic> json) => _$UserRefModelFromJson(json);

@override final  String object;
@override final  String id;

/// Create a copy of UserRefModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserRefModelCopyWith<_UserRefModel> get copyWith => __$UserRefModelCopyWithImpl<_UserRefModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserRefModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserRefModel&&(identical(other.object, object) || other.object == object)&&(identical(other.id, id) || other.id == id));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,object,id);

@override
String toString() {
  return 'UserRefModel(object: $object, id: $id)';
}


}

/// @nodoc
abstract mixin class _$UserRefModelCopyWith<$Res> implements $UserRefModelCopyWith<$Res> {
  factory _$UserRefModelCopyWith(_UserRefModel value, $Res Function(_UserRefModel) _then) = __$UserRefModelCopyWithImpl;
@override @useResult
$Res call({
 String object, String id
});




}
/// @nodoc
class __$UserRefModelCopyWithImpl<$Res>
    implements _$UserRefModelCopyWith<$Res> {
  __$UserRefModelCopyWithImpl(this._self, this._then);

  final _UserRefModel _self;
  final $Res Function(_UserRefModel) _then;

/// Create a copy of UserRefModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? object = null,Object? id = null,}) {
  return _then(_UserRefModel(
object: null == object ? _self.object : object // ignore: cast_nullable_to_non_nullable
as String,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$ParentModel {

 String get type;@JsonKey(name: 'database_id') String get databaseId;
/// Create a copy of ParentModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ParentModelCopyWith<ParentModel> get copyWith => _$ParentModelCopyWithImpl<ParentModel>(this as ParentModel, _$identity);

  /// Serializes this ParentModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ParentModel&&(identical(other.type, type) || other.type == type)&&(identical(other.databaseId, databaseId) || other.databaseId == databaseId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,type,databaseId);

@override
String toString() {
  return 'ParentModel(type: $type, databaseId: $databaseId)';
}


}

/// @nodoc
abstract mixin class $ParentModelCopyWith<$Res>  {
  factory $ParentModelCopyWith(ParentModel value, $Res Function(ParentModel) _then) = _$ParentModelCopyWithImpl;
@useResult
$Res call({
 String type,@JsonKey(name: 'database_id') String databaseId
});




}
/// @nodoc
class _$ParentModelCopyWithImpl<$Res>
    implements $ParentModelCopyWith<$Res> {
  _$ParentModelCopyWithImpl(this._self, this._then);

  final ParentModel _self;
  final $Res Function(ParentModel) _then;

/// Create a copy of ParentModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? type = null,Object? databaseId = null,}) {
  return _then(_self.copyWith(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,databaseId: null == databaseId ? _self.databaseId : databaseId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// @nodoc
@JsonSerializable()

class _ParentModel implements ParentModel {
  const _ParentModel({required this.type, @JsonKey(name: 'database_id') required this.databaseId});
  factory _ParentModel.fromJson(Map<String, dynamic> json) => _$ParentModelFromJson(json);

@override final  String type;
@override@JsonKey(name: 'database_id') final  String databaseId;

/// Create a copy of ParentModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ParentModelCopyWith<_ParentModel> get copyWith => __$ParentModelCopyWithImpl<_ParentModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ParentModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ParentModel&&(identical(other.type, type) || other.type == type)&&(identical(other.databaseId, databaseId) || other.databaseId == databaseId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,type,databaseId);

@override
String toString() {
  return 'ParentModel(type: $type, databaseId: $databaseId)';
}


}

/// @nodoc
abstract mixin class _$ParentModelCopyWith<$Res> implements $ParentModelCopyWith<$Res> {
  factory _$ParentModelCopyWith(_ParentModel value, $Res Function(_ParentModel) _then) = __$ParentModelCopyWithImpl;
@override @useResult
$Res call({
 String type,@JsonKey(name: 'database_id') String databaseId
});




}
/// @nodoc
class __$ParentModelCopyWithImpl<$Res>
    implements _$ParentModelCopyWith<$Res> {
  __$ParentModelCopyWithImpl(this._self, this._then);

  final _ParentModel _self;
  final $Res Function(_ParentModel) _then;

/// Create a copy of ParentModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? type = null,Object? databaseId = null,}) {
  return _then(_ParentModel(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,databaseId: null == databaseId ? _self.databaseId : databaseId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$PropertiesModel {

@JsonKey(name: 'Dictionary') TitleProperty get dictionary;@JsonKey(name: 'Meaning') RichTextProperty get meaning;@JsonKey(name: 'Context') RichTextProperty get context;@JsonKey(name: 'Status') StatusProperty get status;
/// Create a copy of PropertiesModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PropertiesModelCopyWith<PropertiesModel> get copyWith => _$PropertiesModelCopyWithImpl<PropertiesModel>(this as PropertiesModel, _$identity);

  /// Serializes this PropertiesModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PropertiesModel&&(identical(other.dictionary, dictionary) || other.dictionary == dictionary)&&(identical(other.meaning, meaning) || other.meaning == meaning)&&(identical(other.context, context) || other.context == context)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,dictionary,meaning,context,status);

@override
String toString() {
  return 'PropertiesModel(dictionary: $dictionary, meaning: $meaning, context: $context, status: $status)';
}


}

/// @nodoc
abstract mixin class $PropertiesModelCopyWith<$Res>  {
  factory $PropertiesModelCopyWith(PropertiesModel value, $Res Function(PropertiesModel) _then) = _$PropertiesModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'Dictionary') TitleProperty dictionary,@JsonKey(name: 'Meaning') RichTextProperty meaning,@JsonKey(name: 'Context') RichTextProperty context,@JsonKey(name: 'Status') StatusProperty status
});


$TitlePropertyCopyWith<$Res> get dictionary;$RichTextPropertyCopyWith<$Res> get meaning;$RichTextPropertyCopyWith<$Res> get context;$StatusPropertyCopyWith<$Res> get status;

}
/// @nodoc
class _$PropertiesModelCopyWithImpl<$Res>
    implements $PropertiesModelCopyWith<$Res> {
  _$PropertiesModelCopyWithImpl(this._self, this._then);

  final PropertiesModel _self;
  final $Res Function(PropertiesModel) _then;

/// Create a copy of PropertiesModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? dictionary = null,Object? meaning = null,Object? context = null,Object? status = null,}) {
  return _then(_self.copyWith(
dictionary: null == dictionary ? _self.dictionary : dictionary // ignore: cast_nullable_to_non_nullable
as TitleProperty,meaning: null == meaning ? _self.meaning : meaning // ignore: cast_nullable_to_non_nullable
as RichTextProperty,context: null == context ? _self.context : context // ignore: cast_nullable_to_non_nullable
as RichTextProperty,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as StatusProperty,
  ));
}
/// Create a copy of PropertiesModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TitlePropertyCopyWith<$Res> get dictionary {
  
  return $TitlePropertyCopyWith<$Res>(_self.dictionary, (value) {
    return _then(_self.copyWith(dictionary: value));
  });
}/// Create a copy of PropertiesModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RichTextPropertyCopyWith<$Res> get meaning {
  
  return $RichTextPropertyCopyWith<$Res>(_self.meaning, (value) {
    return _then(_self.copyWith(meaning: value));
  });
}/// Create a copy of PropertiesModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RichTextPropertyCopyWith<$Res> get context {
  
  return $RichTextPropertyCopyWith<$Res>(_self.context, (value) {
    return _then(_self.copyWith(context: value));
  });
}/// Create a copy of PropertiesModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StatusPropertyCopyWith<$Res> get status {
  
  return $StatusPropertyCopyWith<$Res>(_self.status, (value) {
    return _then(_self.copyWith(status: value));
  });
}
}


/// @nodoc
@JsonSerializable()

class _PropertiesModel implements PropertiesModel {
  const _PropertiesModel({@JsonKey(name: 'Dictionary') required this.dictionary, @JsonKey(name: 'Meaning') required this.meaning, @JsonKey(name: 'Context') required this.context, @JsonKey(name: 'Status') required this.status});
  factory _PropertiesModel.fromJson(Map<String, dynamic> json) => _$PropertiesModelFromJson(json);

@override@JsonKey(name: 'Dictionary') final  TitleProperty dictionary;
@override@JsonKey(name: 'Meaning') final  RichTextProperty meaning;
@override@JsonKey(name: 'Context') final  RichTextProperty context;
@override@JsonKey(name: 'Status') final  StatusProperty status;

/// Create a copy of PropertiesModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PropertiesModelCopyWith<_PropertiesModel> get copyWith => __$PropertiesModelCopyWithImpl<_PropertiesModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PropertiesModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PropertiesModel&&(identical(other.dictionary, dictionary) || other.dictionary == dictionary)&&(identical(other.meaning, meaning) || other.meaning == meaning)&&(identical(other.context, context) || other.context == context)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,dictionary,meaning,context,status);

@override
String toString() {
  return 'PropertiesModel(dictionary: $dictionary, meaning: $meaning, context: $context, status: $status)';
}


}

/// @nodoc
abstract mixin class _$PropertiesModelCopyWith<$Res> implements $PropertiesModelCopyWith<$Res> {
  factory _$PropertiesModelCopyWith(_PropertiesModel value, $Res Function(_PropertiesModel) _then) = __$PropertiesModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'Dictionary') TitleProperty dictionary,@JsonKey(name: 'Meaning') RichTextProperty meaning,@JsonKey(name: 'Context') RichTextProperty context,@JsonKey(name: 'Status') StatusProperty status
});


@override $TitlePropertyCopyWith<$Res> get dictionary;@override $RichTextPropertyCopyWith<$Res> get meaning;@override $RichTextPropertyCopyWith<$Res> get context;@override $StatusPropertyCopyWith<$Res> get status;

}
/// @nodoc
class __$PropertiesModelCopyWithImpl<$Res>
    implements _$PropertiesModelCopyWith<$Res> {
  __$PropertiesModelCopyWithImpl(this._self, this._then);

  final _PropertiesModel _self;
  final $Res Function(_PropertiesModel) _then;

/// Create a copy of PropertiesModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? dictionary = null,Object? meaning = null,Object? context = null,Object? status = null,}) {
  return _then(_PropertiesModel(
dictionary: null == dictionary ? _self.dictionary : dictionary // ignore: cast_nullable_to_non_nullable
as TitleProperty,meaning: null == meaning ? _self.meaning : meaning // ignore: cast_nullable_to_non_nullable
as RichTextProperty,context: null == context ? _self.context : context // ignore: cast_nullable_to_non_nullable
as RichTextProperty,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as StatusProperty,
  ));
}

/// Create a copy of PropertiesModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TitlePropertyCopyWith<$Res> get dictionary {
  
  return $TitlePropertyCopyWith<$Res>(_self.dictionary, (value) {
    return _then(_self.copyWith(dictionary: value));
  });
}/// Create a copy of PropertiesModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RichTextPropertyCopyWith<$Res> get meaning {
  
  return $RichTextPropertyCopyWith<$Res>(_self.meaning, (value) {
    return _then(_self.copyWith(meaning: value));
  });
}/// Create a copy of PropertiesModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RichTextPropertyCopyWith<$Res> get context {
  
  return $RichTextPropertyCopyWith<$Res>(_self.context, (value) {
    return _then(_self.copyWith(context: value));
  });
}/// Create a copy of PropertiesModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StatusPropertyCopyWith<$Res> get status {
  
  return $StatusPropertyCopyWith<$Res>(_self.status, (value) {
    return _then(_self.copyWith(status: value));
  });
}
}


/// @nodoc
mixin _$TitleProperty {

 String get id; String get type; List<TitleText> get title;
/// Create a copy of TitleProperty
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TitlePropertyCopyWith<TitleProperty> get copyWith => _$TitlePropertyCopyWithImpl<TitleProperty>(this as TitleProperty, _$identity);

  /// Serializes this TitleProperty to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TitleProperty&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type)&&const DeepCollectionEquality().equals(other.title, title));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,type,const DeepCollectionEquality().hash(title));

@override
String toString() {
  return 'TitleProperty(id: $id, type: $type, title: $title)';
}


}

/// @nodoc
abstract mixin class $TitlePropertyCopyWith<$Res>  {
  factory $TitlePropertyCopyWith(TitleProperty value, $Res Function(TitleProperty) _then) = _$TitlePropertyCopyWithImpl;
@useResult
$Res call({
 String id, String type, List<TitleText> title
});




}
/// @nodoc
class _$TitlePropertyCopyWithImpl<$Res>
    implements $TitlePropertyCopyWith<$Res> {
  _$TitlePropertyCopyWithImpl(this._self, this._then);

  final TitleProperty _self;
  final $Res Function(TitleProperty) _then;

/// Create a copy of TitleProperty
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? type = null,Object? title = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as List<TitleText>,
  ));
}

}


/// @nodoc
@JsonSerializable()

class _TitleProperty implements TitleProperty {
  const _TitleProperty({required this.id, required this.type, required final  List<TitleText> title}): _title = title;
  factory _TitleProperty.fromJson(Map<String, dynamic> json) => _$TitlePropertyFromJson(json);

@override final  String id;
@override final  String type;
 final  List<TitleText> _title;
@override List<TitleText> get title {
  if (_title is EqualUnmodifiableListView) return _title;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_title);
}


/// Create a copy of TitleProperty
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TitlePropertyCopyWith<_TitleProperty> get copyWith => __$TitlePropertyCopyWithImpl<_TitleProperty>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TitlePropertyToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TitleProperty&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type)&&const DeepCollectionEquality().equals(other._title, _title));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,type,const DeepCollectionEquality().hash(_title));

@override
String toString() {
  return 'TitleProperty(id: $id, type: $type, title: $title)';
}


}

/// @nodoc
abstract mixin class _$TitlePropertyCopyWith<$Res> implements $TitlePropertyCopyWith<$Res> {
  factory _$TitlePropertyCopyWith(_TitleProperty value, $Res Function(_TitleProperty) _then) = __$TitlePropertyCopyWithImpl;
@override @useResult
$Res call({
 String id, String type, List<TitleText> title
});




}
/// @nodoc
class __$TitlePropertyCopyWithImpl<$Res>
    implements _$TitlePropertyCopyWith<$Res> {
  __$TitlePropertyCopyWithImpl(this._self, this._then);

  final _TitleProperty _self;
  final $Res Function(_TitleProperty) _then;

/// Create a copy of TitleProperty
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? type = null,Object? title = null,}) {
  return _then(_TitleProperty(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self._title : title // ignore: cast_nullable_to_non_nullable
as List<TitleText>,
  ));
}


}


/// @nodoc
mixin _$TitleText {

 String get type; TextContent get text; Annotations get annotations;@JsonKey(name: 'plain_text') String get plainText; String? get href;
/// Create a copy of TitleText
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TitleTextCopyWith<TitleText> get copyWith => _$TitleTextCopyWithImpl<TitleText>(this as TitleText, _$identity);

  /// Serializes this TitleText to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TitleText&&(identical(other.type, type) || other.type == type)&&(identical(other.text, text) || other.text == text)&&(identical(other.annotations, annotations) || other.annotations == annotations)&&(identical(other.plainText, plainText) || other.plainText == plainText)&&(identical(other.href, href) || other.href == href));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,type,text,annotations,plainText,href);

@override
String toString() {
  return 'TitleText(type: $type, text: $text, annotations: $annotations, plainText: $plainText, href: $href)';
}


}

/// @nodoc
abstract mixin class $TitleTextCopyWith<$Res>  {
  factory $TitleTextCopyWith(TitleText value, $Res Function(TitleText) _then) = _$TitleTextCopyWithImpl;
@useResult
$Res call({
 String type, TextContent text, Annotations annotations,@JsonKey(name: 'plain_text') String plainText, String? href
});


$TextContentCopyWith<$Res> get text;$AnnotationsCopyWith<$Res> get annotations;

}
/// @nodoc
class _$TitleTextCopyWithImpl<$Res>
    implements $TitleTextCopyWith<$Res> {
  _$TitleTextCopyWithImpl(this._self, this._then);

  final TitleText _self;
  final $Res Function(TitleText) _then;

/// Create a copy of TitleText
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? type = null,Object? text = null,Object? annotations = null,Object? plainText = null,Object? href = freezed,}) {
  return _then(_self.copyWith(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as TextContent,annotations: null == annotations ? _self.annotations : annotations // ignore: cast_nullable_to_non_nullable
as Annotations,plainText: null == plainText ? _self.plainText : plainText // ignore: cast_nullable_to_non_nullable
as String,href: freezed == href ? _self.href : href // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of TitleText
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TextContentCopyWith<$Res> get text {
  
  return $TextContentCopyWith<$Res>(_self.text, (value) {
    return _then(_self.copyWith(text: value));
  });
}/// Create a copy of TitleText
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AnnotationsCopyWith<$Res> get annotations {
  
  return $AnnotationsCopyWith<$Res>(_self.annotations, (value) {
    return _then(_self.copyWith(annotations: value));
  });
}
}


/// @nodoc
@JsonSerializable()

class _TitleText implements TitleText {
  const _TitleText({required this.type, required this.text, required this.annotations, @JsonKey(name: 'plain_text') required this.plainText, this.href});
  factory _TitleText.fromJson(Map<String, dynamic> json) => _$TitleTextFromJson(json);

@override final  String type;
@override final  TextContent text;
@override final  Annotations annotations;
@override@JsonKey(name: 'plain_text') final  String plainText;
@override final  String? href;

/// Create a copy of TitleText
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TitleTextCopyWith<_TitleText> get copyWith => __$TitleTextCopyWithImpl<_TitleText>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TitleTextToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TitleText&&(identical(other.type, type) || other.type == type)&&(identical(other.text, text) || other.text == text)&&(identical(other.annotations, annotations) || other.annotations == annotations)&&(identical(other.plainText, plainText) || other.plainText == plainText)&&(identical(other.href, href) || other.href == href));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,type,text,annotations,plainText,href);

@override
String toString() {
  return 'TitleText(type: $type, text: $text, annotations: $annotations, plainText: $plainText, href: $href)';
}


}

/// @nodoc
abstract mixin class _$TitleTextCopyWith<$Res> implements $TitleTextCopyWith<$Res> {
  factory _$TitleTextCopyWith(_TitleText value, $Res Function(_TitleText) _then) = __$TitleTextCopyWithImpl;
@override @useResult
$Res call({
 String type, TextContent text, Annotations annotations,@JsonKey(name: 'plain_text') String plainText, String? href
});


@override $TextContentCopyWith<$Res> get text;@override $AnnotationsCopyWith<$Res> get annotations;

}
/// @nodoc
class __$TitleTextCopyWithImpl<$Res>
    implements _$TitleTextCopyWith<$Res> {
  __$TitleTextCopyWithImpl(this._self, this._then);

  final _TitleText _self;
  final $Res Function(_TitleText) _then;

/// Create a copy of TitleText
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? type = null,Object? text = null,Object? annotations = null,Object? plainText = null,Object? href = freezed,}) {
  return _then(_TitleText(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as TextContent,annotations: null == annotations ? _self.annotations : annotations // ignore: cast_nullable_to_non_nullable
as Annotations,plainText: null == plainText ? _self.plainText : plainText // ignore: cast_nullable_to_non_nullable
as String,href: freezed == href ? _self.href : href // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of TitleText
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TextContentCopyWith<$Res> get text {
  
  return $TextContentCopyWith<$Res>(_self.text, (value) {
    return _then(_self.copyWith(text: value));
  });
}/// Create a copy of TitleText
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AnnotationsCopyWith<$Res> get annotations {
  
  return $AnnotationsCopyWith<$Res>(_self.annotations, (value) {
    return _then(_self.copyWith(annotations: value));
  });
}
}


/// @nodoc
mixin _$TextContent {

 String get content; String? get link;
/// Create a copy of TextContent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TextContentCopyWith<TextContent> get copyWith => _$TextContentCopyWithImpl<TextContent>(this as TextContent, _$identity);

  /// Serializes this TextContent to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TextContent&&(identical(other.content, content) || other.content == content)&&(identical(other.link, link) || other.link == link));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,content,link);

@override
String toString() {
  return 'TextContent(content: $content, link: $link)';
}


}

/// @nodoc
abstract mixin class $TextContentCopyWith<$Res>  {
  factory $TextContentCopyWith(TextContent value, $Res Function(TextContent) _then) = _$TextContentCopyWithImpl;
@useResult
$Res call({
 String content, String? link
});




}
/// @nodoc
class _$TextContentCopyWithImpl<$Res>
    implements $TextContentCopyWith<$Res> {
  _$TextContentCopyWithImpl(this._self, this._then);

  final TextContent _self;
  final $Res Function(TextContent) _then;

/// Create a copy of TextContent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? content = null,Object? link = freezed,}) {
  return _then(_self.copyWith(
content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,link: freezed == link ? _self.link : link // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// @nodoc
@JsonSerializable()

class _TextContent implements TextContent {
  const _TextContent({required this.content, this.link});
  factory _TextContent.fromJson(Map<String, dynamic> json) => _$TextContentFromJson(json);

@override final  String content;
@override final  String? link;

/// Create a copy of TextContent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TextContentCopyWith<_TextContent> get copyWith => __$TextContentCopyWithImpl<_TextContent>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TextContentToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TextContent&&(identical(other.content, content) || other.content == content)&&(identical(other.link, link) || other.link == link));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,content,link);

@override
String toString() {
  return 'TextContent(content: $content, link: $link)';
}


}

/// @nodoc
abstract mixin class _$TextContentCopyWith<$Res> implements $TextContentCopyWith<$Res> {
  factory _$TextContentCopyWith(_TextContent value, $Res Function(_TextContent) _then) = __$TextContentCopyWithImpl;
@override @useResult
$Res call({
 String content, String? link
});




}
/// @nodoc
class __$TextContentCopyWithImpl<$Res>
    implements _$TextContentCopyWith<$Res> {
  __$TextContentCopyWithImpl(this._self, this._then);

  final _TextContent _self;
  final $Res Function(_TextContent) _then;

/// Create a copy of TextContent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? content = null,Object? link = freezed,}) {
  return _then(_TextContent(
content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,link: freezed == link ? _self.link : link // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$Annotations {

 bool get bold; bool get italic; bool get strikethrough; bool get underline; bool get code; String get color;
/// Create a copy of Annotations
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AnnotationsCopyWith<Annotations> get copyWith => _$AnnotationsCopyWithImpl<Annotations>(this as Annotations, _$identity);

  /// Serializes this Annotations to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Annotations&&(identical(other.bold, bold) || other.bold == bold)&&(identical(other.italic, italic) || other.italic == italic)&&(identical(other.strikethrough, strikethrough) || other.strikethrough == strikethrough)&&(identical(other.underline, underline) || other.underline == underline)&&(identical(other.code, code) || other.code == code)&&(identical(other.color, color) || other.color == color));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,bold,italic,strikethrough,underline,code,color);

@override
String toString() {
  return 'Annotations(bold: $bold, italic: $italic, strikethrough: $strikethrough, underline: $underline, code: $code, color: $color)';
}


}

/// @nodoc
abstract mixin class $AnnotationsCopyWith<$Res>  {
  factory $AnnotationsCopyWith(Annotations value, $Res Function(Annotations) _then) = _$AnnotationsCopyWithImpl;
@useResult
$Res call({
 bool bold, bool italic, bool strikethrough, bool underline, bool code, String color
});




}
/// @nodoc
class _$AnnotationsCopyWithImpl<$Res>
    implements $AnnotationsCopyWith<$Res> {
  _$AnnotationsCopyWithImpl(this._self, this._then);

  final Annotations _self;
  final $Res Function(Annotations) _then;

/// Create a copy of Annotations
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? bold = null,Object? italic = null,Object? strikethrough = null,Object? underline = null,Object? code = null,Object? color = null,}) {
  return _then(_self.copyWith(
bold: null == bold ? _self.bold : bold // ignore: cast_nullable_to_non_nullable
as bool,italic: null == italic ? _self.italic : italic // ignore: cast_nullable_to_non_nullable
as bool,strikethrough: null == strikethrough ? _self.strikethrough : strikethrough // ignore: cast_nullable_to_non_nullable
as bool,underline: null == underline ? _self.underline : underline // ignore: cast_nullable_to_non_nullable
as bool,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as bool,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// @nodoc
@JsonSerializable()

class _Annotations implements Annotations {
  const _Annotations({required this.bold, required this.italic, required this.strikethrough, required this.underline, required this.code, required this.color});
  factory _Annotations.fromJson(Map<String, dynamic> json) => _$AnnotationsFromJson(json);

@override final  bool bold;
@override final  bool italic;
@override final  bool strikethrough;
@override final  bool underline;
@override final  bool code;
@override final  String color;

/// Create a copy of Annotations
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AnnotationsCopyWith<_Annotations> get copyWith => __$AnnotationsCopyWithImpl<_Annotations>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AnnotationsToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Annotations&&(identical(other.bold, bold) || other.bold == bold)&&(identical(other.italic, italic) || other.italic == italic)&&(identical(other.strikethrough, strikethrough) || other.strikethrough == strikethrough)&&(identical(other.underline, underline) || other.underline == underline)&&(identical(other.code, code) || other.code == code)&&(identical(other.color, color) || other.color == color));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,bold,italic,strikethrough,underline,code,color);

@override
String toString() {
  return 'Annotations(bold: $bold, italic: $italic, strikethrough: $strikethrough, underline: $underline, code: $code, color: $color)';
}


}

/// @nodoc
abstract mixin class _$AnnotationsCopyWith<$Res> implements $AnnotationsCopyWith<$Res> {
  factory _$AnnotationsCopyWith(_Annotations value, $Res Function(_Annotations) _then) = __$AnnotationsCopyWithImpl;
@override @useResult
$Res call({
 bool bold, bool italic, bool strikethrough, bool underline, bool code, String color
});




}
/// @nodoc
class __$AnnotationsCopyWithImpl<$Res>
    implements _$AnnotationsCopyWith<$Res> {
  __$AnnotationsCopyWithImpl(this._self, this._then);

  final _Annotations _self;
  final $Res Function(_Annotations) _then;

/// Create a copy of Annotations
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? bold = null,Object? italic = null,Object? strikethrough = null,Object? underline = null,Object? code = null,Object? color = null,}) {
  return _then(_Annotations(
bold: null == bold ? _self.bold : bold // ignore: cast_nullable_to_non_nullable
as bool,italic: null == italic ? _self.italic : italic // ignore: cast_nullable_to_non_nullable
as bool,strikethrough: null == strikethrough ? _self.strikethrough : strikethrough // ignore: cast_nullable_to_non_nullable
as bool,underline: null == underline ? _self.underline : underline // ignore: cast_nullable_to_non_nullable
as bool,code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as bool,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$RichTextProperty {

 String get id; String get type;@JsonKey(name: 'rich_text') List<RichText> get richText;
/// Create a copy of RichTextProperty
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RichTextPropertyCopyWith<RichTextProperty> get copyWith => _$RichTextPropertyCopyWithImpl<RichTextProperty>(this as RichTextProperty, _$identity);

  /// Serializes this RichTextProperty to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RichTextProperty&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type)&&const DeepCollectionEquality().equals(other.richText, richText));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,type,const DeepCollectionEquality().hash(richText));

@override
String toString() {
  return 'RichTextProperty(id: $id, type: $type, richText: $richText)';
}


}

/// @nodoc
abstract mixin class $RichTextPropertyCopyWith<$Res>  {
  factory $RichTextPropertyCopyWith(RichTextProperty value, $Res Function(RichTextProperty) _then) = _$RichTextPropertyCopyWithImpl;
@useResult
$Res call({
 String id, String type,@JsonKey(name: 'rich_text') List<RichText> richText
});




}
/// @nodoc
class _$RichTextPropertyCopyWithImpl<$Res>
    implements $RichTextPropertyCopyWith<$Res> {
  _$RichTextPropertyCopyWithImpl(this._self, this._then);

  final RichTextProperty _self;
  final $Res Function(RichTextProperty) _then;

/// Create a copy of RichTextProperty
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? type = null,Object? richText = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,richText: null == richText ? _self.richText : richText // ignore: cast_nullable_to_non_nullable
as List<RichText>,
  ));
}

}


/// @nodoc
@JsonSerializable()

class _RichTextProperty implements RichTextProperty {
  const _RichTextProperty({required this.id, required this.type, @JsonKey(name: 'rich_text') required final  List<RichText> richText}): _richText = richText;
  factory _RichTextProperty.fromJson(Map<String, dynamic> json) => _$RichTextPropertyFromJson(json);

@override final  String id;
@override final  String type;
 final  List<RichText> _richText;
@override@JsonKey(name: 'rich_text') List<RichText> get richText {
  if (_richText is EqualUnmodifiableListView) return _richText;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_richText);
}


/// Create a copy of RichTextProperty
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RichTextPropertyCopyWith<_RichTextProperty> get copyWith => __$RichTextPropertyCopyWithImpl<_RichTextProperty>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RichTextPropertyToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RichTextProperty&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type)&&const DeepCollectionEquality().equals(other._richText, _richText));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,type,const DeepCollectionEquality().hash(_richText));

@override
String toString() {
  return 'RichTextProperty(id: $id, type: $type, richText: $richText)';
}


}

/// @nodoc
abstract mixin class _$RichTextPropertyCopyWith<$Res> implements $RichTextPropertyCopyWith<$Res> {
  factory _$RichTextPropertyCopyWith(_RichTextProperty value, $Res Function(_RichTextProperty) _then) = __$RichTextPropertyCopyWithImpl;
@override @useResult
$Res call({
 String id, String type,@JsonKey(name: 'rich_text') List<RichText> richText
});




}
/// @nodoc
class __$RichTextPropertyCopyWithImpl<$Res>
    implements _$RichTextPropertyCopyWith<$Res> {
  __$RichTextPropertyCopyWithImpl(this._self, this._then);

  final _RichTextProperty _self;
  final $Res Function(_RichTextProperty) _then;

/// Create a copy of RichTextProperty
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? type = null,Object? richText = null,}) {
  return _then(_RichTextProperty(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,richText: null == richText ? _self._richText : richText // ignore: cast_nullable_to_non_nullable
as List<RichText>,
  ));
}


}


/// @nodoc
mixin _$RichText {

 String get type; TextContent get text; Annotations get annotations;@JsonKey(name: 'plain_text') String get plainText; String? get href;
/// Create a copy of RichText
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RichTextCopyWith<RichText> get copyWith => _$RichTextCopyWithImpl<RichText>(this as RichText, _$identity);

  /// Serializes this RichText to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RichText&&(identical(other.type, type) || other.type == type)&&(identical(other.text, text) || other.text == text)&&(identical(other.annotations, annotations) || other.annotations == annotations)&&(identical(other.plainText, plainText) || other.plainText == plainText)&&(identical(other.href, href) || other.href == href));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,type,text,annotations,plainText,href);

@override
String toString() {
  return 'RichText(type: $type, text: $text, annotations: $annotations, plainText: $plainText, href: $href)';
}


}

/// @nodoc
abstract mixin class $RichTextCopyWith<$Res>  {
  factory $RichTextCopyWith(RichText value, $Res Function(RichText) _then) = _$RichTextCopyWithImpl;
@useResult
$Res call({
 String type, TextContent text, Annotations annotations,@JsonKey(name: 'plain_text') String plainText, String? href
});


$TextContentCopyWith<$Res> get text;$AnnotationsCopyWith<$Res> get annotations;

}
/// @nodoc
class _$RichTextCopyWithImpl<$Res>
    implements $RichTextCopyWith<$Res> {
  _$RichTextCopyWithImpl(this._self, this._then);

  final RichText _self;
  final $Res Function(RichText) _then;

/// Create a copy of RichText
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? type = null,Object? text = null,Object? annotations = null,Object? plainText = null,Object? href = freezed,}) {
  return _then(_self.copyWith(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as TextContent,annotations: null == annotations ? _self.annotations : annotations // ignore: cast_nullable_to_non_nullable
as Annotations,plainText: null == plainText ? _self.plainText : plainText // ignore: cast_nullable_to_non_nullable
as String,href: freezed == href ? _self.href : href // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of RichText
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TextContentCopyWith<$Res> get text {
  
  return $TextContentCopyWith<$Res>(_self.text, (value) {
    return _then(_self.copyWith(text: value));
  });
}/// Create a copy of RichText
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AnnotationsCopyWith<$Res> get annotations {
  
  return $AnnotationsCopyWith<$Res>(_self.annotations, (value) {
    return _then(_self.copyWith(annotations: value));
  });
}
}


/// @nodoc
@JsonSerializable()

class _RichText implements RichText {
  const _RichText({required this.type, required this.text, required this.annotations, @JsonKey(name: 'plain_text') required this.plainText, this.href});
  factory _RichText.fromJson(Map<String, dynamic> json) => _$RichTextFromJson(json);

@override final  String type;
@override final  TextContent text;
@override final  Annotations annotations;
@override@JsonKey(name: 'plain_text') final  String plainText;
@override final  String? href;

/// Create a copy of RichText
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RichTextCopyWith<_RichText> get copyWith => __$RichTextCopyWithImpl<_RichText>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RichTextToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RichText&&(identical(other.type, type) || other.type == type)&&(identical(other.text, text) || other.text == text)&&(identical(other.annotations, annotations) || other.annotations == annotations)&&(identical(other.plainText, plainText) || other.plainText == plainText)&&(identical(other.href, href) || other.href == href));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,type,text,annotations,plainText,href);

@override
String toString() {
  return 'RichText(type: $type, text: $text, annotations: $annotations, plainText: $plainText, href: $href)';
}


}

/// @nodoc
abstract mixin class _$RichTextCopyWith<$Res> implements $RichTextCopyWith<$Res> {
  factory _$RichTextCopyWith(_RichText value, $Res Function(_RichText) _then) = __$RichTextCopyWithImpl;
@override @useResult
$Res call({
 String type, TextContent text, Annotations annotations,@JsonKey(name: 'plain_text') String plainText, String? href
});


@override $TextContentCopyWith<$Res> get text;@override $AnnotationsCopyWith<$Res> get annotations;

}
/// @nodoc
class __$RichTextCopyWithImpl<$Res>
    implements _$RichTextCopyWith<$Res> {
  __$RichTextCopyWithImpl(this._self, this._then);

  final _RichText _self;
  final $Res Function(_RichText) _then;

/// Create a copy of RichText
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? type = null,Object? text = null,Object? annotations = null,Object? plainText = null,Object? href = freezed,}) {
  return _then(_RichText(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as TextContent,annotations: null == annotations ? _self.annotations : annotations // ignore: cast_nullable_to_non_nullable
as Annotations,plainText: null == plainText ? _self.plainText : plainText // ignore: cast_nullable_to_non_nullable
as String,href: freezed == href ? _self.href : href // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of RichText
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TextContentCopyWith<$Res> get text {
  
  return $TextContentCopyWith<$Res>(_self.text, (value) {
    return _then(_self.copyWith(text: value));
  });
}/// Create a copy of RichText
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AnnotationsCopyWith<$Res> get annotations {
  
  return $AnnotationsCopyWith<$Res>(_self.annotations, (value) {
    return _then(_self.copyWith(annotations: value));
  });
}
}


/// @nodoc
mixin _$StatusProperty {

 String get id; String get type; StatusValue get status;
/// Create a copy of StatusProperty
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StatusPropertyCopyWith<StatusProperty> get copyWith => _$StatusPropertyCopyWithImpl<StatusProperty>(this as StatusProperty, _$identity);

  /// Serializes this StatusProperty to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StatusProperty&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,type,status);

@override
String toString() {
  return 'StatusProperty(id: $id, type: $type, status: $status)';
}


}

/// @nodoc
abstract mixin class $StatusPropertyCopyWith<$Res>  {
  factory $StatusPropertyCopyWith(StatusProperty value, $Res Function(StatusProperty) _then) = _$StatusPropertyCopyWithImpl;
@useResult
$Res call({
 String id, String type, StatusValue status
});


$StatusValueCopyWith<$Res> get status;

}
/// @nodoc
class _$StatusPropertyCopyWithImpl<$Res>
    implements $StatusPropertyCopyWith<$Res> {
  _$StatusPropertyCopyWithImpl(this._self, this._then);

  final StatusProperty _self;
  final $Res Function(StatusProperty) _then;

/// Create a copy of StatusProperty
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? type = null,Object? status = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as StatusValue,
  ));
}
/// Create a copy of StatusProperty
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StatusValueCopyWith<$Res> get status {
  
  return $StatusValueCopyWith<$Res>(_self.status, (value) {
    return _then(_self.copyWith(status: value));
  });
}
}


/// @nodoc
@JsonSerializable()

class _StatusProperty implements StatusProperty {
  const _StatusProperty({required this.id, required this.type, required this.status});
  factory _StatusProperty.fromJson(Map<String, dynamic> json) => _$StatusPropertyFromJson(json);

@override final  String id;
@override final  String type;
@override final  StatusValue status;

/// Create a copy of StatusProperty
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StatusPropertyCopyWith<_StatusProperty> get copyWith => __$StatusPropertyCopyWithImpl<_StatusProperty>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StatusPropertyToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StatusProperty&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,type,status);

@override
String toString() {
  return 'StatusProperty(id: $id, type: $type, status: $status)';
}


}

/// @nodoc
abstract mixin class _$StatusPropertyCopyWith<$Res> implements $StatusPropertyCopyWith<$Res> {
  factory _$StatusPropertyCopyWith(_StatusProperty value, $Res Function(_StatusProperty) _then) = __$StatusPropertyCopyWithImpl;
@override @useResult
$Res call({
 String id, String type, StatusValue status
});


@override $StatusValueCopyWith<$Res> get status;

}
/// @nodoc
class __$StatusPropertyCopyWithImpl<$Res>
    implements _$StatusPropertyCopyWith<$Res> {
  __$StatusPropertyCopyWithImpl(this._self, this._then);

  final _StatusProperty _self;
  final $Res Function(_StatusProperty) _then;

/// Create a copy of StatusProperty
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? type = null,Object? status = null,}) {
  return _then(_StatusProperty(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as StatusValue,
  ));
}

/// Create a copy of StatusProperty
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StatusValueCopyWith<$Res> get status {
  
  return $StatusValueCopyWith<$Res>(_self.status, (value) {
    return _then(_self.copyWith(status: value));
  });
}
}


/// @nodoc
mixin _$StatusValue {

 String get id; String get name; String get color;
/// Create a copy of StatusValue
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StatusValueCopyWith<StatusValue> get copyWith => _$StatusValueCopyWithImpl<StatusValue>(this as StatusValue, _$identity);

  /// Serializes this StatusValue to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StatusValue&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.color, color) || other.color == color));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,color);

@override
String toString() {
  return 'StatusValue(id: $id, name: $name, color: $color)';
}


}

/// @nodoc
abstract mixin class $StatusValueCopyWith<$Res>  {
  factory $StatusValueCopyWith(StatusValue value, $Res Function(StatusValue) _then) = _$StatusValueCopyWithImpl;
@useResult
$Res call({
 String id, String name, String color
});




}
/// @nodoc
class _$StatusValueCopyWithImpl<$Res>
    implements $StatusValueCopyWith<$Res> {
  _$StatusValueCopyWithImpl(this._self, this._then);

  final StatusValue _self;
  final $Res Function(StatusValue) _then;

/// Create a copy of StatusValue
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? color = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// @nodoc
@JsonSerializable()

class _StatusValue implements StatusValue {
  const _StatusValue({required this.id, required this.name, required this.color});
  factory _StatusValue.fromJson(Map<String, dynamic> json) => _$StatusValueFromJson(json);

@override final  String id;
@override final  String name;
@override final  String color;

/// Create a copy of StatusValue
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StatusValueCopyWith<_StatusValue> get copyWith => __$StatusValueCopyWithImpl<_StatusValue>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StatusValueToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StatusValue&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.color, color) || other.color == color));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,color);

@override
String toString() {
  return 'StatusValue(id: $id, name: $name, color: $color)';
}


}

/// @nodoc
abstract mixin class _$StatusValueCopyWith<$Res> implements $StatusValueCopyWith<$Res> {
  factory _$StatusValueCopyWith(_StatusValue value, $Res Function(_StatusValue) _then) = __$StatusValueCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String color
});




}
/// @nodoc
class __$StatusValueCopyWithImpl<$Res>
    implements _$StatusValueCopyWith<$Res> {
  __$StatusValueCopyWithImpl(this._self, this._then);

  final _StatusValue _self;
  final $Res Function(_StatusValue) _then;

/// Create a copy of StatusValue
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? color = null,}) {
  return _then(_StatusValue(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,color: null == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
