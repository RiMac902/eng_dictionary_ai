// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'insert_pages_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$InsertPagesEntity {

 String get id; String get url; String get word; String get meaning; String get context; NotionStatus get status;@JsonKey(name: 'created_time') DateTime get createdAt;@JsonKey(name: 'last_edited_time') DateTime get lastEditedAt;
/// Create a copy of InsertPagesEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InsertPagesEntityCopyWith<InsertPagesEntity> get copyWith => _$InsertPagesEntityCopyWithImpl<InsertPagesEntity>(this as InsertPagesEntity, _$identity);

  /// Serializes this InsertPagesEntity to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InsertPagesEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.url, url) || other.url == url)&&(identical(other.word, word) || other.word == word)&&(identical(other.meaning, meaning) || other.meaning == meaning)&&(identical(other.context, context) || other.context == context)&&(identical(other.status, status) || other.status == status)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.lastEditedAt, lastEditedAt) || other.lastEditedAt == lastEditedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,url,word,meaning,context,status,createdAt,lastEditedAt);

@override
String toString() {
  return 'InsertPagesEntity(id: $id, url: $url, word: $word, meaning: $meaning, context: $context, status: $status, createdAt: $createdAt, lastEditedAt: $lastEditedAt)';
}


}

/// @nodoc
abstract mixin class $InsertPagesEntityCopyWith<$Res>  {
  factory $InsertPagesEntityCopyWith(InsertPagesEntity value, $Res Function(InsertPagesEntity) _then) = _$InsertPagesEntityCopyWithImpl;
@useResult
$Res call({
 String id, String url, String word, String meaning, String context, NotionStatus status,@JsonKey(name: 'created_time') DateTime createdAt,@JsonKey(name: 'last_edited_time') DateTime lastEditedAt
});




}
/// @nodoc
class _$InsertPagesEntityCopyWithImpl<$Res>
    implements $InsertPagesEntityCopyWith<$Res> {
  _$InsertPagesEntityCopyWithImpl(this._self, this._then);

  final InsertPagesEntity _self;
  final $Res Function(InsertPagesEntity) _then;

/// Create a copy of InsertPagesEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? url = null,Object? word = null,Object? meaning = null,Object? context = null,Object? status = null,Object? createdAt = null,Object? lastEditedAt = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,word: null == word ? _self.word : word // ignore: cast_nullable_to_non_nullable
as String,meaning: null == meaning ? _self.meaning : meaning // ignore: cast_nullable_to_non_nullable
as String,context: null == context ? _self.context : context // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as NotionStatus,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,lastEditedAt: null == lastEditedAt ? _self.lastEditedAt : lastEditedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// @nodoc
@JsonSerializable()

class _InsertPagesEntity implements InsertPagesEntity {
  const _InsertPagesEntity({required this.id, required this.url, required this.word, required this.meaning, required this.context, required this.status, @JsonKey(name: 'created_time') required this.createdAt, @JsonKey(name: 'last_edited_time') required this.lastEditedAt});
  factory _InsertPagesEntity.fromJson(Map<String, dynamic> json) => _$InsertPagesEntityFromJson(json);

@override final  String id;
@override final  String url;
@override final  String word;
@override final  String meaning;
@override final  String context;
@override final  NotionStatus status;
@override@JsonKey(name: 'created_time') final  DateTime createdAt;
@override@JsonKey(name: 'last_edited_time') final  DateTime lastEditedAt;

/// Create a copy of InsertPagesEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InsertPagesEntityCopyWith<_InsertPagesEntity> get copyWith => __$InsertPagesEntityCopyWithImpl<_InsertPagesEntity>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$InsertPagesEntityToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _InsertPagesEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.url, url) || other.url == url)&&(identical(other.word, word) || other.word == word)&&(identical(other.meaning, meaning) || other.meaning == meaning)&&(identical(other.context, context) || other.context == context)&&(identical(other.status, status) || other.status == status)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.lastEditedAt, lastEditedAt) || other.lastEditedAt == lastEditedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,url,word,meaning,context,status,createdAt,lastEditedAt);

@override
String toString() {
  return 'InsertPagesEntity(id: $id, url: $url, word: $word, meaning: $meaning, context: $context, status: $status, createdAt: $createdAt, lastEditedAt: $lastEditedAt)';
}


}

/// @nodoc
abstract mixin class _$InsertPagesEntityCopyWith<$Res> implements $InsertPagesEntityCopyWith<$Res> {
  factory _$InsertPagesEntityCopyWith(_InsertPagesEntity value, $Res Function(_InsertPagesEntity) _then) = __$InsertPagesEntityCopyWithImpl;
@override @useResult
$Res call({
 String id, String url, String word, String meaning, String context, NotionStatus status,@JsonKey(name: 'created_time') DateTime createdAt,@JsonKey(name: 'last_edited_time') DateTime lastEditedAt
});




}
/// @nodoc
class __$InsertPagesEntityCopyWithImpl<$Res>
    implements _$InsertPagesEntityCopyWith<$Res> {
  __$InsertPagesEntityCopyWithImpl(this._self, this._then);

  final _InsertPagesEntity _self;
  final $Res Function(_InsertPagesEntity) _then;

/// Create a copy of InsertPagesEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? url = null,Object? word = null,Object? meaning = null,Object? context = null,Object? status = null,Object? createdAt = null,Object? lastEditedAt = null,}) {
  return _then(_InsertPagesEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,word: null == word ? _self.word : word // ignore: cast_nullable_to_non_nullable
as String,meaning: null == meaning ? _self.meaning : meaning // ignore: cast_nullable_to_non_nullable
as String,context: null == context ? _self.context : context // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as NotionStatus,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,lastEditedAt: null == lastEditedAt ? _self.lastEditedAt : lastEditedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
