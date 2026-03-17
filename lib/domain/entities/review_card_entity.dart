import 'package:eng_dictionary_ai/core/constants/status_constants.dart';
import 'package:eng_dictionary_ai/core/services/srs_scheduler.dart';

class ReviewCardEntity {
  final String id;
  final String url;
  final String word;
  final String meaning;
  final String context;
  final NotionStatus status;
  final double ease;
  final int interval;
  final int repetitions;
  final DateTime? lastReviewed;
  final DateTime? nextReview;

  const ReviewCardEntity({
    required this.id,
    required this.url,
    required this.word,
    required this.meaning,
    required this.context,
    required this.status,
    required this.ease,
    required this.interval,
    required this.repetitions,
    required this.lastReviewed,
    required this.nextReview,
  });

  SrsState get srs => SrsState(
        ease: ease,
        interval: interval,
        repetitions: repetitions,
        lastReviewed: lastReviewed,
        nextReview: nextReview,
      );
}
