part of 'review_bloc.dart';

@freezed
abstract class ReviewState with _$ReviewState {
  const factory ReviewState({
    @Default(false) bool loading,
    @Default([]) List<ReviewCardEntity> queue,
    String? error,
  }) = _ReviewState;

  const ReviewState._();

  ReviewCardEntity? get currentCard =>
      queue.isEmpty ? null : queue.first;
}
