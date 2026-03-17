import 'package:eng_dictionary_ai/core/constants/notion_property_constants.dart';
import 'package:eng_dictionary_ai/core/constants/status_constants.dart';

class ReviewCardModel {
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

  ReviewCardModel({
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

  factory ReviewCardModel.fromJson(Map<String, dynamic> json) {
    final props = _map(json['properties']);
    return ReviewCardModel(
      id: json['id']?.toString() ?? '',
      url: json['url']?.toString() ?? '',
      word: _titlePlain(props[NotionPropertyConstants.dictionary]),
      meaning: _richTextPlain(props[NotionPropertyConstants.meaning]),
      context: _richTextPlain(props[NotionPropertyConstants.context]),
      status: NotionStatus.fromString(
        _statusName(props[NotionPropertyConstants.status]),
      ),
      ease: _number(props[NotionPropertyConstants.ease], fallback: 2.5),
      interval: _number(props[NotionPropertyConstants.interval]).round(),
      repetitions: _number(props[NotionPropertyConstants.repetitions]).round(),
      lastReviewed: _date(props[NotionPropertyConstants.lastReviewed]),
      nextReview: _date(props[NotionPropertyConstants.nextReview]),
    );
  }

  static Map<String, dynamic> _map(dynamic value) {
    if (value is Map<String, dynamic>) return value;
    return {};
  }

  static String _titlePlain(dynamic prop) {
    final map = _map(prop);
    final list = map['title'];
    if (list is List && list.isNotEmpty) {
      final first = list.first;
      if (first is Map<String, dynamic>) {
        return first['plain_text']?.toString() ?? '';
      }
    }
    return '';
  }

  static String _richTextPlain(dynamic prop) {
    final map = _map(prop);
    final list = map['rich_text'];
    if (list is List && list.isNotEmpty) {
      final first = list.first;
      if (first is Map<String, dynamic>) {
        return first['plain_text']?.toString() ?? '';
      }
    }
    return '';
  }

  static String _statusName(dynamic prop) {
    final map = _map(prop);
    final status = map['status'];
    if (status is Map<String, dynamic>) {
      return status['name']?.toString() ?? '';
    }
    return '';
  }

  static double _number(dynamic prop, {double fallback = 0}) {
    final map = _map(prop);
    final value = map['number'];
    if (value is num) return value.toDouble();
    return fallback;
  }

  static DateTime? _date(dynamic prop) {
    final map = _map(prop);
    final date = map['date'];
    if (date is Map<String, dynamic>) {
      final start = date['start'];
      if (start is String) {
        return DateTime.tryParse(start);
      }
    }
    return null;
  }
}
