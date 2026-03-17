// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'database_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DatabaseModel {

 String get object; String get id;@JsonKey(name: 'created_time') String get createdTime;@JsonKey(name: 'last_edited_time') String get lastEditedTime; IconModel? get icon; CoverModel? get cover; String get url; List<TitleModel> get title; Map<String, PropertyModel> get properties; ParentModel get parent; bool get archived;@JsonKey(name: 'is_inline') bool? get isInline;
/// Create a copy of DatabaseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DatabaseModelCopyWith<DatabaseModel> get copyWith => _$DatabaseModelCopyWithImpl<DatabaseModel>(this as DatabaseModel, _$identity);

  /// Serializes this DatabaseModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DatabaseModel&&(identical(other.object, object) || other.object == object)&&(identical(other.id, id) || other.id == id)&&(identical(other.createdTime, createdTime) || other.createdTime == createdTime)&&(identical(other.lastEditedTime, lastEditedTime) || other.lastEditedTime == lastEditedTime)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.cover, cover) || other.cover == cover)&&(identical(other.url, url) || other.url == url)&&const DeepCollectionEquality().equals(other.title, title)&&const DeepCollectionEquality().equals(other.properties, properties)&&(identical(other.parent, parent) || other.parent == parent)&&(identical(other.archived, archived) || other.archived == archived)&&(identical(other.isInline, isInline) || other.isInline == isInline));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,object,id,createdTime,lastEditedTime,icon,cover,url,const DeepCollectionEquality().hash(title),const DeepCollectionEquality().hash(properties),parent,archived,isInline);

@override
String toString() {
  return 'DatabaseModel(object: $object, id: $id, createdTime: $createdTime, lastEditedTime: $lastEditedTime, icon: $icon, cover: $cover, url: $url, title: $title, properties: $properties, parent: $parent, archived: $archived, isInline: $isInline)';
}


}

/// @nodoc
abstract mixin class $DatabaseModelCopyWith<$Res>  {
  factory $DatabaseModelCopyWith(DatabaseModel value, $Res Function(DatabaseModel) _then) = _$DatabaseModelCopyWithImpl;
@useResult
$Res call({
 String object, String id,@JsonKey(name: 'created_time') String createdTime,@JsonKey(name: 'last_edited_time') String lastEditedTime, IconModel? icon, CoverModel? cover, String url, List<TitleModel> title, Map<String, PropertyModel> properties, ParentModel parent, bool archived,@JsonKey(name: 'is_inline') bool? isInline
});


$IconModelCopyWith<$Res>? get icon;$CoverModelCopyWith<$Res>? get cover;$ParentModelCopyWith<$Res> get parent;

}
/// @nodoc
class _$DatabaseModelCopyWithImpl<$Res>
    implements $DatabaseModelCopyWith<$Res> {
  _$DatabaseModelCopyWithImpl(this._self, this._then);

  final DatabaseModel _self;
  final $Res Function(DatabaseModel) _then;

/// Create a copy of DatabaseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? object = null,Object? id = null,Object? createdTime = null,Object? lastEditedTime = null,Object? icon = freezed,Object? cover = freezed,Object? url = null,Object? title = null,Object? properties = null,Object? parent = null,Object? archived = null,Object? isInline = freezed,}) {
  return _then(_self.copyWith(
object: null == object ? _self.object : object // ignore: cast_nullable_to_non_nullable
as String,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,createdTime: null == createdTime ? _self.createdTime : createdTime // ignore: cast_nullable_to_non_nullable
as String,lastEditedTime: null == lastEditedTime ? _self.lastEditedTime : lastEditedTime // ignore: cast_nullable_to_non_nullable
as String,icon: freezed == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as IconModel?,cover: freezed == cover ? _self.cover : cover // ignore: cast_nullable_to_non_nullable
as CoverModel?,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as List<TitleModel>,properties: null == properties ? _self.properties : properties // ignore: cast_nullable_to_non_nullable
as Map<String, PropertyModel>,parent: null == parent ? _self.parent : parent // ignore: cast_nullable_to_non_nullable
as ParentModel,archived: null == archived ? _self.archived : archived // ignore: cast_nullable_to_non_nullable
as bool,isInline: freezed == isInline ? _self.isInline : isInline // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}
/// Create a copy of DatabaseModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$IconModelCopyWith<$Res>? get icon {
    if (_self.icon == null) {
    return null;
  }

  return $IconModelCopyWith<$Res>(_self.icon!, (value) {
    return _then(_self.copyWith(icon: value));
  });
}/// Create a copy of DatabaseModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CoverModelCopyWith<$Res>? get cover {
    if (_self.cover == null) {
    return null;
  }

  return $CoverModelCopyWith<$Res>(_self.cover!, (value) {
    return _then(_self.copyWith(cover: value));
  });
}/// Create a copy of DatabaseModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ParentModelCopyWith<$Res> get parent {
  
  return $ParentModelCopyWith<$Res>(_self.parent, (value) {
    return _then(_self.copyWith(parent: value));
  });
}
}


/// @nodoc
@JsonSerializable()

class _DatabaseModel implements DatabaseModel {
  const _DatabaseModel({required this.object, required this.id, @JsonKey(name: 'created_time') required this.createdTime, @JsonKey(name: 'last_edited_time') required this.lastEditedTime, this.icon, this.cover, required this.url, required final  List<TitleModel> title, required final  Map<String, PropertyModel> properties, required this.parent, required this.archived, @JsonKey(name: 'is_inline') this.isInline}): _title = title,_properties = properties;
  factory _DatabaseModel.fromJson(Map<String, dynamic> json) => _$DatabaseModelFromJson(json);

@override final  String object;
@override final  String id;
@override@JsonKey(name: 'created_time') final  String createdTime;
@override@JsonKey(name: 'last_edited_time') final  String lastEditedTime;
@override final  IconModel? icon;
@override final  CoverModel? cover;
@override final  String url;
 final  List<TitleModel> _title;
@override List<TitleModel> get title {
  if (_title is EqualUnmodifiableListView) return _title;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_title);
}

 final  Map<String, PropertyModel> _properties;
@override Map<String, PropertyModel> get properties {
  if (_properties is EqualUnmodifiableMapView) return _properties;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_properties);
}

@override final  ParentModel parent;
@override final  bool archived;
@override@JsonKey(name: 'is_inline') final  bool? isInline;

/// Create a copy of DatabaseModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DatabaseModelCopyWith<_DatabaseModel> get copyWith => __$DatabaseModelCopyWithImpl<_DatabaseModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DatabaseModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DatabaseModel&&(identical(other.object, object) || other.object == object)&&(identical(other.id, id) || other.id == id)&&(identical(other.createdTime, createdTime) || other.createdTime == createdTime)&&(identical(other.lastEditedTime, lastEditedTime) || other.lastEditedTime == lastEditedTime)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.cover, cover) || other.cover == cover)&&(identical(other.url, url) || other.url == url)&&const DeepCollectionEquality().equals(other._title, _title)&&const DeepCollectionEquality().equals(other._properties, _properties)&&(identical(other.parent, parent) || other.parent == parent)&&(identical(other.archived, archived) || other.archived == archived)&&(identical(other.isInline, isInline) || other.isInline == isInline));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,object,id,createdTime,lastEditedTime,icon,cover,url,const DeepCollectionEquality().hash(_title),const DeepCollectionEquality().hash(_properties),parent,archived,isInline);

@override
String toString() {
  return 'DatabaseModel(object: $object, id: $id, createdTime: $createdTime, lastEditedTime: $lastEditedTime, icon: $icon, cover: $cover, url: $url, title: $title, properties: $properties, parent: $parent, archived: $archived, isInline: $isInline)';
}


}

/// @nodoc
abstract mixin class _$DatabaseModelCopyWith<$Res> implements $DatabaseModelCopyWith<$Res> {
  factory _$DatabaseModelCopyWith(_DatabaseModel value, $Res Function(_DatabaseModel) _then) = __$DatabaseModelCopyWithImpl;
@override @useResult
$Res call({
 String object, String id,@JsonKey(name: 'created_time') String createdTime,@JsonKey(name: 'last_edited_time') String lastEditedTime, IconModel? icon, CoverModel? cover, String url, List<TitleModel> title, Map<String, PropertyModel> properties, ParentModel parent, bool archived,@JsonKey(name: 'is_inline') bool? isInline
});


@override $IconModelCopyWith<$Res>? get icon;@override $CoverModelCopyWith<$Res>? get cover;@override $ParentModelCopyWith<$Res> get parent;

}
/// @nodoc
class __$DatabaseModelCopyWithImpl<$Res>
    implements _$DatabaseModelCopyWith<$Res> {
  __$DatabaseModelCopyWithImpl(this._self, this._then);

  final _DatabaseModel _self;
  final $Res Function(_DatabaseModel) _then;

/// Create a copy of DatabaseModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? object = null,Object? id = null,Object? createdTime = null,Object? lastEditedTime = null,Object? icon = freezed,Object? cover = freezed,Object? url = null,Object? title = null,Object? properties = null,Object? parent = null,Object? archived = null,Object? isInline = freezed,}) {
  return _then(_DatabaseModel(
object: null == object ? _self.object : object // ignore: cast_nullable_to_non_nullable
as String,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,createdTime: null == createdTime ? _self.createdTime : createdTime // ignore: cast_nullable_to_non_nullable
as String,lastEditedTime: null == lastEditedTime ? _self.lastEditedTime : lastEditedTime // ignore: cast_nullable_to_non_nullable
as String,icon: freezed == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as IconModel?,cover: freezed == cover ? _self.cover : cover // ignore: cast_nullable_to_non_nullable
as CoverModel?,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self._title : title // ignore: cast_nullable_to_non_nullable
as List<TitleModel>,properties: null == properties ? _self._properties : properties // ignore: cast_nullable_to_non_nullable
as Map<String, PropertyModel>,parent: null == parent ? _self.parent : parent // ignore: cast_nullable_to_non_nullable
as ParentModel,archived: null == archived ? _self.archived : archived // ignore: cast_nullable_to_non_nullable
as bool,isInline: freezed == isInline ? _self.isInline : isInline // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

/// Create a copy of DatabaseModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$IconModelCopyWith<$Res>? get icon {
    if (_self.icon == null) {
    return null;
  }

  return $IconModelCopyWith<$Res>(_self.icon!, (value) {
    return _then(_self.copyWith(icon: value));
  });
}/// Create a copy of DatabaseModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CoverModelCopyWith<$Res>? get cover {
    if (_self.cover == null) {
    return null;
  }

  return $CoverModelCopyWith<$Res>(_self.cover!, (value) {
    return _then(_self.copyWith(cover: value));
  });
}/// Create a copy of DatabaseModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ParentModelCopyWith<$Res> get parent {
  
  return $ParentModelCopyWith<$Res>(_self.parent, (value) {
    return _then(_self.copyWith(parent: value));
  });
}
}


/// @nodoc
mixin _$IconModel {

 String get type; String? get emoji;
/// Create a copy of IconModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$IconModelCopyWith<IconModel> get copyWith => _$IconModelCopyWithImpl<IconModel>(this as IconModel, _$identity);

  /// Serializes this IconModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is IconModel&&(identical(other.type, type) || other.type == type)&&(identical(other.emoji, emoji) || other.emoji == emoji));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,type,emoji);

@override
String toString() {
  return 'IconModel(type: $type, emoji: $emoji)';
}


}

/// @nodoc
abstract mixin class $IconModelCopyWith<$Res>  {
  factory $IconModelCopyWith(IconModel value, $Res Function(IconModel) _then) = _$IconModelCopyWithImpl;
@useResult
$Res call({
 String type, String? emoji
});




}
/// @nodoc
class _$IconModelCopyWithImpl<$Res>
    implements $IconModelCopyWith<$Res> {
  _$IconModelCopyWithImpl(this._self, this._then);

  final IconModel _self;
  final $Res Function(IconModel) _then;

/// Create a copy of IconModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? type = null,Object? emoji = freezed,}) {
  return _then(_self.copyWith(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,emoji: freezed == emoji ? _self.emoji : emoji // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// @nodoc
@JsonSerializable()

class _IconModel implements IconModel {
  const _IconModel({required this.type, this.emoji});
  factory _IconModel.fromJson(Map<String, dynamic> json) => _$IconModelFromJson(json);

@override final  String type;
@override final  String? emoji;

/// Create a copy of IconModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$IconModelCopyWith<_IconModel> get copyWith => __$IconModelCopyWithImpl<_IconModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$IconModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _IconModel&&(identical(other.type, type) || other.type == type)&&(identical(other.emoji, emoji) || other.emoji == emoji));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,type,emoji);

@override
String toString() {
  return 'IconModel(type: $type, emoji: $emoji)';
}


}

/// @nodoc
abstract mixin class _$IconModelCopyWith<$Res> implements $IconModelCopyWith<$Res> {
  factory _$IconModelCopyWith(_IconModel value, $Res Function(_IconModel) _then) = __$IconModelCopyWithImpl;
@override @useResult
$Res call({
 String type, String? emoji
});




}
/// @nodoc
class __$IconModelCopyWithImpl<$Res>
    implements _$IconModelCopyWith<$Res> {
  __$IconModelCopyWithImpl(this._self, this._then);

  final _IconModel _self;
  final $Res Function(_IconModel) _then;

/// Create a copy of IconModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? type = null,Object? emoji = freezed,}) {
  return _then(_IconModel(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,emoji: freezed == emoji ? _self.emoji : emoji // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$CoverModel {

 String get type; ExternalModel? get external;
/// Create a copy of CoverModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CoverModelCopyWith<CoverModel> get copyWith => _$CoverModelCopyWithImpl<CoverModel>(this as CoverModel, _$identity);

  /// Serializes this CoverModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CoverModel&&(identical(other.type, type) || other.type == type)&&(identical(other.external, external) || other.external == external));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,type,external);

@override
String toString() {
  return 'CoverModel(type: $type, external: $external)';
}


}

/// @nodoc
abstract mixin class $CoverModelCopyWith<$Res>  {
  factory $CoverModelCopyWith(CoverModel value, $Res Function(CoverModel) _then) = _$CoverModelCopyWithImpl;
@useResult
$Res call({
 String type, ExternalModel? external
});


$ExternalModelCopyWith<$Res>? get external;

}
/// @nodoc
class _$CoverModelCopyWithImpl<$Res>
    implements $CoverModelCopyWith<$Res> {
  _$CoverModelCopyWithImpl(this._self, this._then);

  final CoverModel _self;
  final $Res Function(CoverModel) _then;

/// Create a copy of CoverModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? type = null,Object? external = freezed,}) {
  return _then(_self.copyWith(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,external: freezed == external ? _self.external : external // ignore: cast_nullable_to_non_nullable
as ExternalModel?,
  ));
}
/// Create a copy of CoverModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ExternalModelCopyWith<$Res>? get external {
    if (_self.external == null) {
    return null;
  }

  return $ExternalModelCopyWith<$Res>(_self.external!, (value) {
    return _then(_self.copyWith(external: value));
  });
}
}


/// @nodoc
@JsonSerializable()

class _CoverModel implements CoverModel {
  const _CoverModel({required this.type, this.external});
  factory _CoverModel.fromJson(Map<String, dynamic> json) => _$CoverModelFromJson(json);

@override final  String type;
@override final  ExternalModel? external;

/// Create a copy of CoverModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CoverModelCopyWith<_CoverModel> get copyWith => __$CoverModelCopyWithImpl<_CoverModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CoverModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CoverModel&&(identical(other.type, type) || other.type == type)&&(identical(other.external, external) || other.external == external));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,type,external);

@override
String toString() {
  return 'CoverModel(type: $type, external: $external)';
}


}

/// @nodoc
abstract mixin class _$CoverModelCopyWith<$Res> implements $CoverModelCopyWith<$Res> {
  factory _$CoverModelCopyWith(_CoverModel value, $Res Function(_CoverModel) _then) = __$CoverModelCopyWithImpl;
@override @useResult
$Res call({
 String type, ExternalModel? external
});


@override $ExternalModelCopyWith<$Res>? get external;

}
/// @nodoc
class __$CoverModelCopyWithImpl<$Res>
    implements _$CoverModelCopyWith<$Res> {
  __$CoverModelCopyWithImpl(this._self, this._then);

  final _CoverModel _self;
  final $Res Function(_CoverModel) _then;

/// Create a copy of CoverModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? type = null,Object? external = freezed,}) {
  return _then(_CoverModel(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,external: freezed == external ? _self.external : external // ignore: cast_nullable_to_non_nullable
as ExternalModel?,
  ));
}

/// Create a copy of CoverModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ExternalModelCopyWith<$Res>? get external {
    if (_self.external == null) {
    return null;
  }

  return $ExternalModelCopyWith<$Res>(_self.external!, (value) {
    return _then(_self.copyWith(external: value));
  });
}
}


/// @nodoc
mixin _$ExternalModel {

 String get url;
/// Create a copy of ExternalModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExternalModelCopyWith<ExternalModel> get copyWith => _$ExternalModelCopyWithImpl<ExternalModel>(this as ExternalModel, _$identity);

  /// Serializes this ExternalModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExternalModel&&(identical(other.url, url) || other.url == url));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,url);

@override
String toString() {
  return 'ExternalModel(url: $url)';
}


}

/// @nodoc
abstract mixin class $ExternalModelCopyWith<$Res>  {
  factory $ExternalModelCopyWith(ExternalModel value, $Res Function(ExternalModel) _then) = _$ExternalModelCopyWithImpl;
@useResult
$Res call({
 String url
});




}
/// @nodoc
class _$ExternalModelCopyWithImpl<$Res>
    implements $ExternalModelCopyWith<$Res> {
  _$ExternalModelCopyWithImpl(this._self, this._then);

  final ExternalModel _self;
  final $Res Function(ExternalModel) _then;

/// Create a copy of ExternalModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? url = null,}) {
  return _then(_self.copyWith(
url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// @nodoc
@JsonSerializable()

class _ExternalModel implements ExternalModel {
  const _ExternalModel({required this.url});
  factory _ExternalModel.fromJson(Map<String, dynamic> json) => _$ExternalModelFromJson(json);

@override final  String url;

/// Create a copy of ExternalModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExternalModelCopyWith<_ExternalModel> get copyWith => __$ExternalModelCopyWithImpl<_ExternalModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ExternalModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExternalModel&&(identical(other.url, url) || other.url == url));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,url);

@override
String toString() {
  return 'ExternalModel(url: $url)';
}


}

/// @nodoc
abstract mixin class _$ExternalModelCopyWith<$Res> implements $ExternalModelCopyWith<$Res> {
  factory _$ExternalModelCopyWith(_ExternalModel value, $Res Function(_ExternalModel) _then) = __$ExternalModelCopyWithImpl;
@override @useResult
$Res call({
 String url
});




}
/// @nodoc
class __$ExternalModelCopyWithImpl<$Res>
    implements _$ExternalModelCopyWith<$Res> {
  __$ExternalModelCopyWithImpl(this._self, this._then);

  final _ExternalModel _self;
  final $Res Function(_ExternalModel) _then;

/// Create a copy of ExternalModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? url = null,}) {
  return _then(_ExternalModel(
url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$TitleModel {

 String get type; TextModel get text; AnnotationsModel get annotations;@JsonKey(name: 'plain_text') String get plainText; String? get href;
/// Create a copy of TitleModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TitleModelCopyWith<TitleModel> get copyWith => _$TitleModelCopyWithImpl<TitleModel>(this as TitleModel, _$identity);

  /// Serializes this TitleModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TitleModel&&(identical(other.type, type) || other.type == type)&&(identical(other.text, text) || other.text == text)&&(identical(other.annotations, annotations) || other.annotations == annotations)&&(identical(other.plainText, plainText) || other.plainText == plainText)&&(identical(other.href, href) || other.href == href));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,type,text,annotations,plainText,href);

@override
String toString() {
  return 'TitleModel(type: $type, text: $text, annotations: $annotations, plainText: $plainText, href: $href)';
}


}

/// @nodoc
abstract mixin class $TitleModelCopyWith<$Res>  {
  factory $TitleModelCopyWith(TitleModel value, $Res Function(TitleModel) _then) = _$TitleModelCopyWithImpl;
@useResult
$Res call({
 String type, TextModel text, AnnotationsModel annotations,@JsonKey(name: 'plain_text') String plainText, String? href
});


$TextModelCopyWith<$Res> get text;$AnnotationsModelCopyWith<$Res> get annotations;

}
/// @nodoc
class _$TitleModelCopyWithImpl<$Res>
    implements $TitleModelCopyWith<$Res> {
  _$TitleModelCopyWithImpl(this._self, this._then);

  final TitleModel _self;
  final $Res Function(TitleModel) _then;

/// Create a copy of TitleModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? type = null,Object? text = null,Object? annotations = null,Object? plainText = null,Object? href = freezed,}) {
  return _then(_self.copyWith(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as TextModel,annotations: null == annotations ? _self.annotations : annotations // ignore: cast_nullable_to_non_nullable
as AnnotationsModel,plainText: null == plainText ? _self.plainText : plainText // ignore: cast_nullable_to_non_nullable
as String,href: freezed == href ? _self.href : href // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of TitleModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TextModelCopyWith<$Res> get text {
  
  return $TextModelCopyWith<$Res>(_self.text, (value) {
    return _then(_self.copyWith(text: value));
  });
}/// Create a copy of TitleModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AnnotationsModelCopyWith<$Res> get annotations {
  
  return $AnnotationsModelCopyWith<$Res>(_self.annotations, (value) {
    return _then(_self.copyWith(annotations: value));
  });
}
}


/// @nodoc
@JsonSerializable()

class _TitleModel implements TitleModel {
  const _TitleModel({required this.type, required this.text, required this.annotations, @JsonKey(name: 'plain_text') required this.plainText, this.href});
  factory _TitleModel.fromJson(Map<String, dynamic> json) => _$TitleModelFromJson(json);

@override final  String type;
@override final  TextModel text;
@override final  AnnotationsModel annotations;
@override@JsonKey(name: 'plain_text') final  String plainText;
@override final  String? href;

/// Create a copy of TitleModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TitleModelCopyWith<_TitleModel> get copyWith => __$TitleModelCopyWithImpl<_TitleModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TitleModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TitleModel&&(identical(other.type, type) || other.type == type)&&(identical(other.text, text) || other.text == text)&&(identical(other.annotations, annotations) || other.annotations == annotations)&&(identical(other.plainText, plainText) || other.plainText == plainText)&&(identical(other.href, href) || other.href == href));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,type,text,annotations,plainText,href);

@override
String toString() {
  return 'TitleModel(type: $type, text: $text, annotations: $annotations, plainText: $plainText, href: $href)';
}


}

/// @nodoc
abstract mixin class _$TitleModelCopyWith<$Res> implements $TitleModelCopyWith<$Res> {
  factory _$TitleModelCopyWith(_TitleModel value, $Res Function(_TitleModel) _then) = __$TitleModelCopyWithImpl;
@override @useResult
$Res call({
 String type, TextModel text, AnnotationsModel annotations,@JsonKey(name: 'plain_text') String plainText, String? href
});


@override $TextModelCopyWith<$Res> get text;@override $AnnotationsModelCopyWith<$Res> get annotations;

}
/// @nodoc
class __$TitleModelCopyWithImpl<$Res>
    implements _$TitleModelCopyWith<$Res> {
  __$TitleModelCopyWithImpl(this._self, this._then);

  final _TitleModel _self;
  final $Res Function(_TitleModel) _then;

/// Create a copy of TitleModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? type = null,Object? text = null,Object? annotations = null,Object? plainText = null,Object? href = freezed,}) {
  return _then(_TitleModel(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as TextModel,annotations: null == annotations ? _self.annotations : annotations // ignore: cast_nullable_to_non_nullable
as AnnotationsModel,plainText: null == plainText ? _self.plainText : plainText // ignore: cast_nullable_to_non_nullable
as String,href: freezed == href ? _self.href : href // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of TitleModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TextModelCopyWith<$Res> get text {
  
  return $TextModelCopyWith<$Res>(_self.text, (value) {
    return _then(_self.copyWith(text: value));
  });
}/// Create a copy of TitleModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AnnotationsModelCopyWith<$Res> get annotations {
  
  return $AnnotationsModelCopyWith<$Res>(_self.annotations, (value) {
    return _then(_self.copyWith(annotations: value));
  });
}
}


/// @nodoc
mixin _$TextModel {

 String get content; String? get link;
/// Create a copy of TextModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TextModelCopyWith<TextModel> get copyWith => _$TextModelCopyWithImpl<TextModel>(this as TextModel, _$identity);

  /// Serializes this TextModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TextModel&&(identical(other.content, content) || other.content == content)&&(identical(other.link, link) || other.link == link));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,content,link);

@override
String toString() {
  return 'TextModel(content: $content, link: $link)';
}


}

/// @nodoc
abstract mixin class $TextModelCopyWith<$Res>  {
  factory $TextModelCopyWith(TextModel value, $Res Function(TextModel) _then) = _$TextModelCopyWithImpl;
@useResult
$Res call({
 String content, String? link
});




}
/// @nodoc
class _$TextModelCopyWithImpl<$Res>
    implements $TextModelCopyWith<$Res> {
  _$TextModelCopyWithImpl(this._self, this._then);

  final TextModel _self;
  final $Res Function(TextModel) _then;

/// Create a copy of TextModel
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

class _TextModel implements TextModel {
  const _TextModel({required this.content, this.link});
  factory _TextModel.fromJson(Map<String, dynamic> json) => _$TextModelFromJson(json);

@override final  String content;
@override final  String? link;

/// Create a copy of TextModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TextModelCopyWith<_TextModel> get copyWith => __$TextModelCopyWithImpl<_TextModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TextModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TextModel&&(identical(other.content, content) || other.content == content)&&(identical(other.link, link) || other.link == link));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,content,link);

@override
String toString() {
  return 'TextModel(content: $content, link: $link)';
}


}

/// @nodoc
abstract mixin class _$TextModelCopyWith<$Res> implements $TextModelCopyWith<$Res> {
  factory _$TextModelCopyWith(_TextModel value, $Res Function(_TextModel) _then) = __$TextModelCopyWithImpl;
@override @useResult
$Res call({
 String content, String? link
});




}
/// @nodoc
class __$TextModelCopyWithImpl<$Res>
    implements _$TextModelCopyWith<$Res> {
  __$TextModelCopyWithImpl(this._self, this._then);

  final _TextModel _self;
  final $Res Function(_TextModel) _then;

/// Create a copy of TextModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? content = null,Object? link = freezed,}) {
  return _then(_TextModel(
content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,link: freezed == link ? _self.link : link // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$AnnotationsModel {

 bool get bold; bool get italic; bool get strikethrough; bool get underline; bool get code; String get color;
/// Create a copy of AnnotationsModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AnnotationsModelCopyWith<AnnotationsModel> get copyWith => _$AnnotationsModelCopyWithImpl<AnnotationsModel>(this as AnnotationsModel, _$identity);

  /// Serializes this AnnotationsModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AnnotationsModel&&(identical(other.bold, bold) || other.bold == bold)&&(identical(other.italic, italic) || other.italic == italic)&&(identical(other.strikethrough, strikethrough) || other.strikethrough == strikethrough)&&(identical(other.underline, underline) || other.underline == underline)&&(identical(other.code, code) || other.code == code)&&(identical(other.color, color) || other.color == color));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,bold,italic,strikethrough,underline,code,color);

@override
String toString() {
  return 'AnnotationsModel(bold: $bold, italic: $italic, strikethrough: $strikethrough, underline: $underline, code: $code, color: $color)';
}


}

/// @nodoc
abstract mixin class $AnnotationsModelCopyWith<$Res>  {
  factory $AnnotationsModelCopyWith(AnnotationsModel value, $Res Function(AnnotationsModel) _then) = _$AnnotationsModelCopyWithImpl;
@useResult
$Res call({
 bool bold, bool italic, bool strikethrough, bool underline, bool code, String color
});




}
/// @nodoc
class _$AnnotationsModelCopyWithImpl<$Res>
    implements $AnnotationsModelCopyWith<$Res> {
  _$AnnotationsModelCopyWithImpl(this._self, this._then);

  final AnnotationsModel _self;
  final $Res Function(AnnotationsModel) _then;

/// Create a copy of AnnotationsModel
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

class _AnnotationsModel implements AnnotationsModel {
  const _AnnotationsModel({required this.bold, required this.italic, required this.strikethrough, required this.underline, required this.code, required this.color});
  factory _AnnotationsModel.fromJson(Map<String, dynamic> json) => _$AnnotationsModelFromJson(json);

@override final  bool bold;
@override final  bool italic;
@override final  bool strikethrough;
@override final  bool underline;
@override final  bool code;
@override final  String color;

/// Create a copy of AnnotationsModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AnnotationsModelCopyWith<_AnnotationsModel> get copyWith => __$AnnotationsModelCopyWithImpl<_AnnotationsModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AnnotationsModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AnnotationsModel&&(identical(other.bold, bold) || other.bold == bold)&&(identical(other.italic, italic) || other.italic == italic)&&(identical(other.strikethrough, strikethrough) || other.strikethrough == strikethrough)&&(identical(other.underline, underline) || other.underline == underline)&&(identical(other.code, code) || other.code == code)&&(identical(other.color, color) || other.color == color));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,bold,italic,strikethrough,underline,code,color);

@override
String toString() {
  return 'AnnotationsModel(bold: $bold, italic: $italic, strikethrough: $strikethrough, underline: $underline, code: $code, color: $color)';
}


}

/// @nodoc
abstract mixin class _$AnnotationsModelCopyWith<$Res> implements $AnnotationsModelCopyWith<$Res> {
  factory _$AnnotationsModelCopyWith(_AnnotationsModel value, $Res Function(_AnnotationsModel) _then) = __$AnnotationsModelCopyWithImpl;
@override @useResult
$Res call({
 bool bold, bool italic, bool strikethrough, bool underline, bool code, String color
});




}
/// @nodoc
class __$AnnotationsModelCopyWithImpl<$Res>
    implements _$AnnotationsModelCopyWith<$Res> {
  __$AnnotationsModelCopyWithImpl(this._self, this._then);

  final _AnnotationsModel _self;
  final $Res Function(_AnnotationsModel) _then;

/// Create a copy of AnnotationsModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? bold = null,Object? italic = null,Object? strikethrough = null,Object? underline = null,Object? code = null,Object? color = null,}) {
  return _then(_AnnotationsModel(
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
mixin _$PropertyModel {

 String get id; String get name; String get type; Map<String, dynamic>? get people; Map<String, dynamic>? get checkbox; Map<String, dynamic>? get number;@JsonKey(name: 'rich_text') Map<String, dynamic>? get richText; Map<String, dynamic>? get date; Map<String, dynamic>? get relation; Map<String, dynamic>? get rollup;@JsonKey(name: 'multi_select') Map<String, dynamic>? get multiSelect; Map<String, dynamic>? get files; Map<String, dynamic>? get select; Map<String, dynamic>? get title;
/// Create a copy of PropertyModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PropertyModelCopyWith<PropertyModel> get copyWith => _$PropertyModelCopyWithImpl<PropertyModel>(this as PropertyModel, _$identity);

  /// Serializes this PropertyModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PropertyModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.type, type) || other.type == type)&&const DeepCollectionEquality().equals(other.people, people)&&const DeepCollectionEquality().equals(other.checkbox, checkbox)&&const DeepCollectionEquality().equals(other.number, number)&&const DeepCollectionEquality().equals(other.richText, richText)&&const DeepCollectionEquality().equals(other.date, date)&&const DeepCollectionEquality().equals(other.relation, relation)&&const DeepCollectionEquality().equals(other.rollup, rollup)&&const DeepCollectionEquality().equals(other.multiSelect, multiSelect)&&const DeepCollectionEquality().equals(other.files, files)&&const DeepCollectionEquality().equals(other.select, select)&&const DeepCollectionEquality().equals(other.title, title));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,type,const DeepCollectionEquality().hash(people),const DeepCollectionEquality().hash(checkbox),const DeepCollectionEquality().hash(number),const DeepCollectionEquality().hash(richText),const DeepCollectionEquality().hash(date),const DeepCollectionEquality().hash(relation),const DeepCollectionEquality().hash(rollup),const DeepCollectionEquality().hash(multiSelect),const DeepCollectionEquality().hash(files),const DeepCollectionEquality().hash(select),const DeepCollectionEquality().hash(title));

@override
String toString() {
  return 'PropertyModel(id: $id, name: $name, type: $type, people: $people, checkbox: $checkbox, number: $number, richText: $richText, date: $date, relation: $relation, rollup: $rollup, multiSelect: $multiSelect, files: $files, select: $select, title: $title)';
}


}

/// @nodoc
abstract mixin class $PropertyModelCopyWith<$Res>  {
  factory $PropertyModelCopyWith(PropertyModel value, $Res Function(PropertyModel) _then) = _$PropertyModelCopyWithImpl;
@useResult
$Res call({
 String id, String name, String type, Map<String, dynamic>? people, Map<String, dynamic>? checkbox, Map<String, dynamic>? number,@JsonKey(name: 'rich_text') Map<String, dynamic>? richText, Map<String, dynamic>? date, Map<String, dynamic>? relation, Map<String, dynamic>? rollup,@JsonKey(name: 'multi_select') Map<String, dynamic>? multiSelect, Map<String, dynamic>? files, Map<String, dynamic>? select, Map<String, dynamic>? title
});




}
/// @nodoc
class _$PropertyModelCopyWithImpl<$Res>
    implements $PropertyModelCopyWith<$Res> {
  _$PropertyModelCopyWithImpl(this._self, this._then);

  final PropertyModel _self;
  final $Res Function(PropertyModel) _then;

/// Create a copy of PropertyModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? type = null,Object? people = freezed,Object? checkbox = freezed,Object? number = freezed,Object? richText = freezed,Object? date = freezed,Object? relation = freezed,Object? rollup = freezed,Object? multiSelect = freezed,Object? files = freezed,Object? select = freezed,Object? title = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,people: freezed == people ? _self.people : people // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,checkbox: freezed == checkbox ? _self.checkbox : checkbox // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,number: freezed == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,richText: freezed == richText ? _self.richText : richText // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,date: freezed == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,relation: freezed == relation ? _self.relation : relation // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,rollup: freezed == rollup ? _self.rollup : rollup // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,multiSelect: freezed == multiSelect ? _self.multiSelect : multiSelect // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,files: freezed == files ? _self.files : files // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,select: freezed == select ? _self.select : select // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,
  ));
}

}


/// @nodoc
@JsonSerializable()

class _PropertyModel implements PropertyModel {
  const _PropertyModel({required this.id, required this.name, required this.type, final  Map<String, dynamic>? people, final  Map<String, dynamic>? checkbox, final  Map<String, dynamic>? number, @JsonKey(name: 'rich_text') final  Map<String, dynamic>? richText, final  Map<String, dynamic>? date, final  Map<String, dynamic>? relation, final  Map<String, dynamic>? rollup, @JsonKey(name: 'multi_select') final  Map<String, dynamic>? multiSelect, final  Map<String, dynamic>? files, final  Map<String, dynamic>? select, final  Map<String, dynamic>? title}): _people = people,_checkbox = checkbox,_number = number,_richText = richText,_date = date,_relation = relation,_rollup = rollup,_multiSelect = multiSelect,_files = files,_select = select,_title = title;
  factory _PropertyModel.fromJson(Map<String, dynamic> json) => _$PropertyModelFromJson(json);

@override final  String id;
@override final  String name;
@override final  String type;
 final  Map<String, dynamic>? _people;
@override Map<String, dynamic>? get people {
  final value = _people;
  if (value == null) return null;
  if (_people is EqualUnmodifiableMapView) return _people;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

 final  Map<String, dynamic>? _checkbox;
@override Map<String, dynamic>? get checkbox {
  final value = _checkbox;
  if (value == null) return null;
  if (_checkbox is EqualUnmodifiableMapView) return _checkbox;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

 final  Map<String, dynamic>? _number;
@override Map<String, dynamic>? get number {
  final value = _number;
  if (value == null) return null;
  if (_number is EqualUnmodifiableMapView) return _number;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

 final  Map<String, dynamic>? _richText;
@override@JsonKey(name: 'rich_text') Map<String, dynamic>? get richText {
  final value = _richText;
  if (value == null) return null;
  if (_richText is EqualUnmodifiableMapView) return _richText;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

 final  Map<String, dynamic>? _date;
@override Map<String, dynamic>? get date {
  final value = _date;
  if (value == null) return null;
  if (_date is EqualUnmodifiableMapView) return _date;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

 final  Map<String, dynamic>? _relation;
@override Map<String, dynamic>? get relation {
  final value = _relation;
  if (value == null) return null;
  if (_relation is EqualUnmodifiableMapView) return _relation;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

 final  Map<String, dynamic>? _rollup;
@override Map<String, dynamic>? get rollup {
  final value = _rollup;
  if (value == null) return null;
  if (_rollup is EqualUnmodifiableMapView) return _rollup;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

 final  Map<String, dynamic>? _multiSelect;
@override@JsonKey(name: 'multi_select') Map<String, dynamic>? get multiSelect {
  final value = _multiSelect;
  if (value == null) return null;
  if (_multiSelect is EqualUnmodifiableMapView) return _multiSelect;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

 final  Map<String, dynamic>? _files;
@override Map<String, dynamic>? get files {
  final value = _files;
  if (value == null) return null;
  if (_files is EqualUnmodifiableMapView) return _files;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

 final  Map<String, dynamic>? _select;
@override Map<String, dynamic>? get select {
  final value = _select;
  if (value == null) return null;
  if (_select is EqualUnmodifiableMapView) return _select;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

 final  Map<String, dynamic>? _title;
@override Map<String, dynamic>? get title {
  final value = _title;
  if (value == null) return null;
  if (_title is EqualUnmodifiableMapView) return _title;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}


/// Create a copy of PropertyModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PropertyModelCopyWith<_PropertyModel> get copyWith => __$PropertyModelCopyWithImpl<_PropertyModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PropertyModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PropertyModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.type, type) || other.type == type)&&const DeepCollectionEquality().equals(other._people, _people)&&const DeepCollectionEquality().equals(other._checkbox, _checkbox)&&const DeepCollectionEquality().equals(other._number, _number)&&const DeepCollectionEquality().equals(other._richText, _richText)&&const DeepCollectionEquality().equals(other._date, _date)&&const DeepCollectionEquality().equals(other._relation, _relation)&&const DeepCollectionEquality().equals(other._rollup, _rollup)&&const DeepCollectionEquality().equals(other._multiSelect, _multiSelect)&&const DeepCollectionEquality().equals(other._files, _files)&&const DeepCollectionEquality().equals(other._select, _select)&&const DeepCollectionEquality().equals(other._title, _title));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,type,const DeepCollectionEquality().hash(_people),const DeepCollectionEquality().hash(_checkbox),const DeepCollectionEquality().hash(_number),const DeepCollectionEquality().hash(_richText),const DeepCollectionEquality().hash(_date),const DeepCollectionEquality().hash(_relation),const DeepCollectionEquality().hash(_rollup),const DeepCollectionEquality().hash(_multiSelect),const DeepCollectionEquality().hash(_files),const DeepCollectionEquality().hash(_select),const DeepCollectionEquality().hash(_title));

@override
String toString() {
  return 'PropertyModel(id: $id, name: $name, type: $type, people: $people, checkbox: $checkbox, number: $number, richText: $richText, date: $date, relation: $relation, rollup: $rollup, multiSelect: $multiSelect, files: $files, select: $select, title: $title)';
}


}

/// @nodoc
abstract mixin class _$PropertyModelCopyWith<$Res> implements $PropertyModelCopyWith<$Res> {
  factory _$PropertyModelCopyWith(_PropertyModel value, $Res Function(_PropertyModel) _then) = __$PropertyModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String type, Map<String, dynamic>? people, Map<String, dynamic>? checkbox, Map<String, dynamic>? number,@JsonKey(name: 'rich_text') Map<String, dynamic>? richText, Map<String, dynamic>? date, Map<String, dynamic>? relation, Map<String, dynamic>? rollup,@JsonKey(name: 'multi_select') Map<String, dynamic>? multiSelect, Map<String, dynamic>? files, Map<String, dynamic>? select, Map<String, dynamic>? title
});




}
/// @nodoc
class __$PropertyModelCopyWithImpl<$Res>
    implements _$PropertyModelCopyWith<$Res> {
  __$PropertyModelCopyWithImpl(this._self, this._then);

  final _PropertyModel _self;
  final $Res Function(_PropertyModel) _then;

/// Create a copy of PropertyModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? type = null,Object? people = freezed,Object? checkbox = freezed,Object? number = freezed,Object? richText = freezed,Object? date = freezed,Object? relation = freezed,Object? rollup = freezed,Object? multiSelect = freezed,Object? files = freezed,Object? select = freezed,Object? title = freezed,}) {
  return _then(_PropertyModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,people: freezed == people ? _self._people : people // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,checkbox: freezed == checkbox ? _self._checkbox : checkbox // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,number: freezed == number ? _self._number : number // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,richText: freezed == richText ? _self._richText : richText // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,date: freezed == date ? _self._date : date // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,relation: freezed == relation ? _self._relation : relation // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,rollup: freezed == rollup ? _self._rollup : rollup // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,multiSelect: freezed == multiSelect ? _self._multiSelect : multiSelect // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,files: freezed == files ? _self._files : files // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,select: freezed == select ? _self._select : select // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,title: freezed == title ? _self._title : title // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,
  ));
}


}


/// @nodoc
mixin _$ParentModel {

 String get type;@JsonKey(name: 'page_id') String get pageId;
/// Create a copy of ParentModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ParentModelCopyWith<ParentModel> get copyWith => _$ParentModelCopyWithImpl<ParentModel>(this as ParentModel, _$identity);

  /// Serializes this ParentModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ParentModel&&(identical(other.type, type) || other.type == type)&&(identical(other.pageId, pageId) || other.pageId == pageId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,type,pageId);

@override
String toString() {
  return 'ParentModel(type: $type, pageId: $pageId)';
}


}

/// @nodoc
abstract mixin class $ParentModelCopyWith<$Res>  {
  factory $ParentModelCopyWith(ParentModel value, $Res Function(ParentModel) _then) = _$ParentModelCopyWithImpl;
@useResult
$Res call({
 String type,@JsonKey(name: 'page_id') String pageId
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
@pragma('vm:prefer-inline') @override $Res call({Object? type = null,Object? pageId = null,}) {
  return _then(_self.copyWith(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,pageId: null == pageId ? _self.pageId : pageId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// @nodoc
@JsonSerializable()

class _ParentModel implements ParentModel {
  const _ParentModel({required this.type, @JsonKey(name: 'page_id') required this.pageId});
  factory _ParentModel.fromJson(Map<String, dynamic> json) => _$ParentModelFromJson(json);

@override final  String type;
@override@JsonKey(name: 'page_id') final  String pageId;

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
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ParentModel&&(identical(other.type, type) || other.type == type)&&(identical(other.pageId, pageId) || other.pageId == pageId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,type,pageId);

@override
String toString() {
  return 'ParentModel(type: $type, pageId: $pageId)';
}


}

/// @nodoc
abstract mixin class _$ParentModelCopyWith<$Res> implements $ParentModelCopyWith<$Res> {
  factory _$ParentModelCopyWith(_ParentModel value, $Res Function(_ParentModel) _then) = __$ParentModelCopyWithImpl;
@override @useResult
$Res call({
 String type,@JsonKey(name: 'page_id') String pageId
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
@override @pragma('vm:prefer-inline') $Res call({Object? type = null,Object? pageId = null,}) {
  return _then(_ParentModel(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,pageId: null == pageId ? _self.pageId : pageId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
