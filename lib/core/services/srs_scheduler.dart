import 'dart:math';

enum ReviewRating { again, hard, good, easy }

class SrsState {
  final double ease;
  final int interval;
  final int repetitions;
  final DateTime? lastReviewed;
  final DateTime? nextReview;

  const SrsState({
    required this.ease,
    required this.interval,
    required this.repetitions,
    this.lastReviewed,
    this.nextReview,
  });

  factory SrsState.defaults() {
    return const SrsState(ease: 2.5, interval: 0, repetitions: 0);
  }

  SrsState copyWith({
    double? ease,
    int? interval,
    int? repetitions,
    DateTime? lastReviewed,
    DateTime? nextReview,
  }) {
    return SrsState(
      ease: ease ?? this.ease,
      interval: interval ?? this.interval,
      repetitions: repetitions ?? this.repetitions,
      lastReviewed: lastReviewed ?? this.lastReviewed,
      nextReview: nextReview ?? this.nextReview,
    );
  }
}

class SrsScheduler {
  static SrsState schedule(
    SrsState state,
    ReviewRating rating, {
    DateTime? now,
  }) {
    final current = now ?? DateTime.now();
    final quality = _qualityForRating(rating);

    double ease = state.ease;
    int repetitions = state.repetitions;
    int interval = state.interval;

    if (quality < 3) {
      repetitions = 0;
      interval = 1;
    } else {
      repetitions += 1;
      if (repetitions == 1) {
        interval = 1;
      } else if (repetitions == 2) {
        interval = 6;
      } else {
        interval = max(1, (interval * ease).round());
      }
    }

    final delta =
        0.1 - (5 - quality) * (0.08 + (5 - quality) * 0.02);
    ease = (ease + delta).clamp(1.3, 2.8);

    final nextReview = current.add(Duration(days: interval));

    return SrsState(
      ease: ease,
      interval: interval,
      repetitions: repetitions,
      lastReviewed: current,
      nextReview: nextReview,
    );
  }

  static int _qualityForRating(ReviewRating rating) {
    switch (rating) {
      case ReviewRating.again:
        return 0;
      case ReviewRating.hard:
        return 3;
      case ReviewRating.good:
        return 4;
      case ReviewRating.easy:
        return 5;
    }
  }
}
