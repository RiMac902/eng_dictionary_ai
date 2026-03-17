// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'review_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ReviewEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReviewEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ReviewEvent()';
}


}

/// @nodoc
class $ReviewEventCopyWith<$Res>  {
$ReviewEventCopyWith(ReviewEvent _, $Res Function(ReviewEvent) __);
}


/// @nodoc


class LoadReview implements ReviewEvent {
  const LoadReview();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadReview);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ReviewEvent.loadReview()';
}


}




/// @nodoc


class RateCard implements ReviewEvent {
  const RateCard(this.card, this.rating);
  

 final  ReviewCardEntity card;
 final  ReviewRating rating;

/// Create a copy of ReviewEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RateCardCopyWith<RateCard> get copyWith => _$RateCardCopyWithImpl<RateCard>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RateCard&&(identical(other.card, card) || other.card == card)&&(identical(other.rating, rating) || other.rating == rating));
}


@override
int get hashCode => Object.hash(runtimeType,card,rating);

@override
String toString() {
  return 'ReviewEvent.rateCard(card: $card, rating: $rating)';
}


}

/// @nodoc
abstract mixin class $RateCardCopyWith<$Res> implements $ReviewEventCopyWith<$Res> {
  factory $RateCardCopyWith(RateCard value, $Res Function(RateCard) _then) = _$RateCardCopyWithImpl;
@useResult
$Res call({
 ReviewCardEntity card, ReviewRating rating
});




}
/// @nodoc
class _$RateCardCopyWithImpl<$Res>
    implements $RateCardCopyWith<$Res> {
  _$RateCardCopyWithImpl(this._self, this._then);

  final RateCard _self;
  final $Res Function(RateCard) _then;

/// Create a copy of ReviewEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? card = null,Object? rating = null,}) {
  return _then(RateCard(
null == card ? _self.card : card // ignore: cast_nullable_to_non_nullable
as ReviewCardEntity,null == rating ? _self.rating : rating // ignore: cast_nullable_to_non_nullable
as ReviewRating,
  ));
}


}

/// @nodoc


class ClearError implements ReviewEvent {
  const ClearError();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ClearError);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ReviewEvent.clearError()';
}


}




/// @nodoc
mixin _$ReviewState {

 bool get loading; List<ReviewCardEntity> get queue; String? get error;
/// Create a copy of ReviewState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReviewStateCopyWith<ReviewState> get copyWith => _$ReviewStateCopyWithImpl<ReviewState>(this as ReviewState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReviewState&&(identical(other.loading, loading) || other.loading == loading)&&const DeepCollectionEquality().equals(other.queue, queue)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,loading,const DeepCollectionEquality().hash(queue),error);

@override
String toString() {
  return 'ReviewState(loading: $loading, queue: $queue, error: $error)';
}


}

/// @nodoc
abstract mixin class $ReviewStateCopyWith<$Res>  {
  factory $ReviewStateCopyWith(ReviewState value, $Res Function(ReviewState) _then) = _$ReviewStateCopyWithImpl;
@useResult
$Res call({
 bool loading, List<ReviewCardEntity> queue, String? error
});




}
/// @nodoc
class _$ReviewStateCopyWithImpl<$Res>
    implements $ReviewStateCopyWith<$Res> {
  _$ReviewStateCopyWithImpl(this._self, this._then);

  final ReviewState _self;
  final $Res Function(ReviewState) _then;

/// Create a copy of ReviewState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loading = null,Object? queue = null,Object? error = freezed,}) {
  return _then(_self.copyWith(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,queue: null == queue ? _self.queue : queue // ignore: cast_nullable_to_non_nullable
as List<ReviewCardEntity>,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// @nodoc


class _ReviewState extends ReviewState {
  const _ReviewState({this.loading = false, final  List<ReviewCardEntity> queue = const [], this.error}): _queue = queue,super._();
  

@override@JsonKey() final  bool loading;
 final  List<ReviewCardEntity> _queue;
@override@JsonKey() List<ReviewCardEntity> get queue {
  if (_queue is EqualUnmodifiableListView) return _queue;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_queue);
}

@override final  String? error;

/// Create a copy of ReviewState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReviewStateCopyWith<_ReviewState> get copyWith => __$ReviewStateCopyWithImpl<_ReviewState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReviewState&&(identical(other.loading, loading) || other.loading == loading)&&const DeepCollectionEquality().equals(other._queue, _queue)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,loading,const DeepCollectionEquality().hash(_queue),error);

@override
String toString() {
  return 'ReviewState(loading: $loading, queue: $queue, error: $error)';
}


}

/// @nodoc
abstract mixin class _$ReviewStateCopyWith<$Res> implements $ReviewStateCopyWith<$Res> {
  factory _$ReviewStateCopyWith(_ReviewState value, $Res Function(_ReviewState) _then) = __$ReviewStateCopyWithImpl;
@override @useResult
$Res call({
 bool loading, List<ReviewCardEntity> queue, String? error
});




}
/// @nodoc
class __$ReviewStateCopyWithImpl<$Res>
    implements _$ReviewStateCopyWith<$Res> {
  __$ReviewStateCopyWithImpl(this._self, this._then);

  final _ReviewState _self;
  final $Res Function(_ReviewState) _then;

/// Create a copy of ReviewState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loading = null,Object? queue = null,Object? error = freezed,}) {
  return _then(_ReviewState(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,queue: null == queue ? _self._queue : queue // ignore: cast_nullable_to_non_nullable
as List<ReviewCardEntity>,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
