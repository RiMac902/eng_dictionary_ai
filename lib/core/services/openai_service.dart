import 'dart:developer' as dev;
import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:eng_dictionary_ai/core/constants/api_constants.dart';
import 'package:eng_dictionary_ai/core/error/failures.dart';
import 'package:eng_dictionary_ai/core/services/srs_scheduler.dart';
import 'package:eng_dictionary_ai/data/models/translate_with_context_model/translate_with_context_model.dart';
import 'package:eng_dictionary_ai/domain/entities/review_pack_entity.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class OpenAiService {
  final Dio _dio;

  OpenAiService(this._dio);

  static const String _systemPrompt = '''
You are a translation assistant.
Reply with plain text only, no markdown, using exactly this format:
Translated: <Ukrainian translation>
Context: <1-2 sentence English story, around 30-50 words, that naturally uses the input>
''';

  TaskEither<AiFailure, TranslateWithContextModel> translateWithContext(
    String word,
  ) {
    dev.log('Starting translation for word: $word', name: 'OpenAiService');

    return TaskEither.tryCatch(
      () async {
        final response = await _dio.post<Map<String, dynamic>>(
          '${ApiConstants.openAiBaseUrl}/chat/completions',
          options: Options(
            headers: {
              'Authorization': 'Bearer ${ApiConstants.openAiApiKey}',
              'Content-Type': 'application/json',
            },
          ),
          data: {
            'model': ApiConstants.openAiModel,
            'temperature': 0.2,
            'messages': [
              {'role': 'system', 'content': _systemPrompt},
              {'role': 'user', 'content': word},
            ],
          },
        );

        final content = _extractContent(response.data);
        if (content == null || content.trim().isEmpty) {
          throw Exception('No output from OpenAI');
        }

        final parsed = _parseStructuredContent(content);
        if (parsed.translated.isEmpty && parsed.context.isEmpty) {
          throw Exception('Failed to parse OpenAI response');
        }

        dev.log('Successfully parsed response', name: 'OpenAiService');
        return parsed;
      },
      (e, stackTrace) {
        dev.log(
          'Error in translateWithContext',
          name: 'OpenAiService',
          error: e,
          stackTrace: stackTrace,
        );
        return AiFailure(e.toString());
      },
    );
  }

  Stream<TranslateWithContextModel> streamTranslateWithContext(
    String word,
  ) async* {
    dev.log(
      'Starting streaming translation for word: $word',
      name: 'OpenAiService',
    );

    final response = await _dio.post<ResponseBody>(
      '${ApiConstants.openAiBaseUrl}/chat/completions',
      options: Options(
        responseType: ResponseType.stream,
        headers: {
          'Authorization': 'Bearer ${ApiConstants.openAiApiKey}',
          'Content-Type': 'application/json',
          'Accept': 'text/event-stream',
        },
      ),
      data: {
        'model': ApiConstants.openAiModel,
        'temperature': 0.2,
        'stream': true,
        'messages': [
          {'role': 'system', 'content': _systemPrompt},
          {'role': 'user', 'content': word},
        ],
      },
    );

    final responseBody = response.data;
    if (responseBody == null) {
      throw Exception('No stream body from OpenAI');
    }

    final buffer = StringBuffer();
    final lines = responseBody.stream
        .cast<List<int>>()
        .transform(utf8.decoder)
        .transform(const LineSplitter());

    await for (final line in lines) {
      final trimmed = line.trim();
      if (!trimmed.startsWith('data:')) {
        continue;
      }

      final payload = trimmed.substring(5).trim();
      if (payload.isEmpty) {
        continue;
      }
      if (payload == '[DONE]') {
        break;
      }

      Map<String, dynamic> chunk;
      try {
        chunk = jsonDecode(payload) as Map<String, dynamic>;
      } catch (_) {
        continue;
      }

      final delta = _extractStreamDeltaContent(chunk);
      if (delta.isEmpty) {
        continue;
      }

      buffer.write(delta);
      yield _parseStructuredContent(buffer.toString());
    }

    final parsed = _parseStructuredContent(buffer.toString());
    if (parsed.translated.isEmpty && parsed.context.isEmpty) {
      throw Exception('No streamed output from OpenAI');
    }
  }

  String? _extractContent(Map<String, dynamic>? data) {
    if (data == null) return null;

    final choices = data['choices'];
    if (choices is! List || choices.isEmpty) return null;

    final firstChoice = choices.first;
    if (firstChoice is! Map<String, dynamic>) return null;

    final message = firstChoice['message'];
    if (message is! Map<String, dynamic>) return null;

    final content = message['content'];
    return content is String ? content : null;
  }

  String _extractStreamDeltaContent(Map<String, dynamic> data) {
    final choices = data['choices'];
    if (choices is! List || choices.isEmpty) return '';

    final firstChoice = choices.first;
    if (firstChoice is! Map<String, dynamic>) return '';

    final delta = firstChoice['delta'];
    if (delta is! Map<String, dynamic>) return '';

    final content = delta['content'];
    if (content is String) {
      return content;
    }
    if (content is List) {
      return content
          .whereType<Map<String, dynamic>>()
          .map((item) => item['text'])
          .whereType<String>()
          .join();
    }
    return '';
  }

  TranslateWithContextModel _parseStructuredContent(String content) {
    final cleaned = content.replaceAll('```', '').replaceAll('\r', '').trim();

    final translatedMatch = RegExp(
      r'translated\s*:',
      caseSensitive: false,
    ).firstMatch(cleaned);
    final contextMatch = RegExp(
      r'context\s*:',
      caseSensitive: false,
    ).firstMatch(cleaned);

    var translated = '';
    var context = '';

    if (translatedMatch != null) {
      final translatedStart = translatedMatch.end;
      final translatedEnd = contextMatch?.start ?? cleaned.length;
      translated = cleaned.substring(translatedStart, translatedEnd).trim();
    }

    if (contextMatch != null) {
      context = cleaned.substring(contextMatch.end).trim();
    }

    if (translated.isEmpty && context.isEmpty && cleaned.isNotEmpty) {
      translated = cleaned;
    }

    return TranslateWithContextModel(translated: translated, context: context);
  }

  static const String _srsSystemPrompt = '''
You are an SRS (spaced repetition) algorithm. Given current state and user rating, output the next state as valid JSON only, no markdown:
{"ease": number, "interval": number, "repetitions": number, "next_review_days": number}
Rules: rating again=reset (repetitions 0, interval 1); hard/good/easy=advance. ease in [1.3, 2.8]. next_review_days = days from now.
''';

  Future<Either<AiFailure, SrsState>> computeNextSrsState(
    SrsState current,
    ReviewRating rating,
  ) async {
    final ratingStr = switch (rating) {
      ReviewRating.again => 'again',
      ReviewRating.hard => 'hard',
      ReviewRating.good => 'good',
      ReviewRating.easy => 'easy',
    };
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        '${ApiConstants.openAiBaseUrl}/chat/completions',
        options: Options(
          headers: {
            'Authorization': 'Bearer ${ApiConstants.openAiApiKey}',
            'Content-Type': 'application/json',
          },
        ),
        data: {
          'model': ApiConstants.openAiModel,
          'temperature': 0.1,
          'messages': [
            {'role': 'system', 'content': _srsSystemPrompt},
            {
              'role': 'user',
              'content':
                  'current: ease=${current.ease} interval=${current.interval} repetitions=${current.repetitions}. rating=$ratingStr',
            },
          ],
        },
      );
      final content = _extractContent(response.data);
      if (content == null || content.trim().isEmpty) {
        return Left(AiFailure('No SRS response from OpenAI'));
      }
      final cleaned = content.replaceAll('```json', '').replaceAll('```', '').trim();
      final map = jsonDecode(cleaned) as Map<String, dynamic>;
      final ease = (map['ease'] as num?)?.toDouble() ?? 2.5;
      final interval = (map['interval'] as num?)?.toInt() ?? 1;
      final repetitions = (map['repetitions'] as num?)?.toInt() ?? 0;
      final nextDays = (map['next_review_days'] as num?)?.toInt() ?? 1;
      final now = DateTime.now();
      final nextReview = now.add(Duration(days: nextDays));
      return Right(SrsState(
        ease: ease.clamp(1.3, 2.8),
        interval: interval,
        repetitions: repetitions,
        lastReviewed: now,
        nextReview: nextReview,
      ));
    } catch (e, stackTrace) {
      dev.log(
        'Error in computeNextSrsState',
        name: 'OpenAiService',
        error: e,
        stackTrace: stackTrace,
      );
      return Left(AiFailure(e.toString()));
    }
  }

  static const String _packsSystemPrompt = '''
You formulate review packs for spaced repetition. Given a list of words with optional next_review date, output valid JSON only, no markdown:
{"packs": [{"name": "string", "word_ids": ["id1", "id2"]}]}
Create packs like "Due today", "Overdue", "New words", or by theme. Preserve exact word_ids from input. Order packs by priority (due first).
''';

  Future<Either<AiFailure, List<ReviewPackEntity>>> suggestReviewPacks(
    List<({String id, String word, DateTime? nextReview})> words,
  ) async {
    if (words.isEmpty) return Right([]);
    final lines = words.map((w) {
      final next = w.nextReview?.toIso8601String() ?? 'null';
      return '${w.id}|${w.word}|$next';
    }).join('\n');
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        '${ApiConstants.openAiBaseUrl}/chat/completions',
        options: Options(
          headers: {
            'Authorization': 'Bearer ${ApiConstants.openAiApiKey}',
            'Content-Type': 'application/json',
          },
        ),
        data: {
          'model': ApiConstants.openAiModel,
          'temperature': 0.3,
          'messages': [
            {'role': 'system', 'content': _packsSystemPrompt},
            {'role': 'user', 'content': 'Words:\n$lines'},
          ],
        },
      );
      final content = _extractContent(response.data);
      if (content == null || content.trim().isEmpty) {
        return Right([]);
      }
      final cleaned = content.replaceAll('```json', '').replaceAll('```', '').trim();
      final map = jsonDecode(cleaned) as Map<String, dynamic>;
      final packsList = map['packs'];
      if (packsList is! List) return Right([]);
      final packs = <ReviewPackEntity>[];
      for (final p in packsList) {
        if (p is Map<String, dynamic>) {
          final name = p['name'] as String? ?? '';
          final ids = p['word_ids'];
          if (ids is List) {
            packs.add(ReviewPackEntity(
              name: name,
              wordIds: ids.map((e) => e.toString()).toList(),
            ));
          }
        }
      }
      return Right(packs);
    } catch (e, stackTrace) {
      dev.log(
        'Error in suggestReviewPacks',
        name: 'OpenAiService',
        error: e,
        stackTrace: stackTrace,
      );
      return Left(AiFailure(e.toString()));
    }
  }
}
