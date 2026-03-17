part of 'review_bloc.dart';

@freezed
sealed class ReviewEvent with _$ReviewEvent {
  const factory ReviewEvent.loadReview() = LoadReview;
  const factory ReviewEvent.rateCard(ReviewCardEntity card, ReviewRating rating) =
      RateCard;
  const factory ReviewEvent.clearError() = ClearError;
}
