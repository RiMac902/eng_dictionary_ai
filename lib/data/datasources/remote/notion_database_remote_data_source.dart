import 'package:eng_dictionary_ai/core/constants/database_constants.dart';
import 'package:eng_dictionary_ai/core/constants/notion_property_constants.dart';
import 'package:eng_dictionary_ai/core/error/failures.dart';
import 'package:eng_dictionary_ai/core/network/dio_clinet.dart';
import 'package:eng_dictionary_ai/data/models/database_model/database_model.dart';
import 'package:eng_dictionary_ai/data/models/pages_model/pages_model.dart';
import 'package:eng_dictionary_ai/data/models/review_card_model.dart';
import 'package:eng_dictionary_ai/core/services/srs_scheduler.dart';
import 'package:eng_dictionary_ai/domain/params/insert_row_params/insert_row_params.dart';
import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'dart:developer' as dev;
import 'dart:io';

abstract interface class NotionDatabaseRemoteDataSource {
  Future<Either<NotionApiFailure, List<DatabaseModel>>> getDatabases();
  Future<Either<NotionApiFailure, List<InsertPagesResponseModel>>> fetchWords();
  Future<Either<NotionApiFailure, List<ReviewCardModel>>> fetchReviewQueue();
  Future<Either<NotionApiFailure, ReviewCardModel>> updateReviewState(
    String pageId,
    SrsState state,
  );
  Future<Either<NotionApiFailure, List<InsertPagesResponseModel>>> insertRow(
    InsertRowParams params,
  );
}

@Injectable(as: NotionDatabaseRemoteDataSource)
class NotionDatabaseRemoteDataSourceImpl
    implements NotionDatabaseRemoteDataSource {
  final DioClient _dio;
  Set<String>? _propertyNamesCache;
  DateTime? _propertyNamesFetchedAt;

  NotionDatabaseRemoteDataSourceImpl(this._dio);

  Future<Set<String>> _getPropertyNames({bool forceRefresh = false}) async {
    final now = DateTime.now();
    if (!forceRefresh &&
        _propertyNamesCache != null &&
        _propertyNamesFetchedAt != null &&
        now.difference(_propertyNamesFetchedAt!).inMinutes < 5) {
      return _propertyNamesCache!;
    }
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        DatabaseConstants.databaseUrl,
      );
      final data = response.data;
      final props = data?['properties'];
      if (props is Map<String, dynamic>) {
        _propertyNamesCache = props.keys.toSet();
        _propertyNamesFetchedAt = now;
        return _propertyNamesCache!;
      }
    } catch (e, stackTrace) {
      dev.log(
        'Failed to load database properties',
        name: 'NotionDatabaseRemoteDataSource',
        error: e,
        stackTrace: stackTrace,
      );
    }
    return _propertyNamesCache ?? <String>{};
  }

  NotionApiFailure _toFailure(Object error) {
    if (error is DioException) {
      if (error.response?.data != null) {
        return NotionApiFailure('Notion API error: ${error.response?.data}');
      }

      if (error.type == DioExceptionType.connectionError) {
        final innerError = error.error;
        if (innerError is SocketException &&
            innerError.osError?.message == 'Operation not permitted') {
          return const NotionApiFailure(
            'Network access to Notion is blocked by the app sandbox. '
            'On macOS, enable outgoing network connections for the app.',
          );
        }

        return NotionApiFailure(
          'Unable to connect to Notion: ${error.message}',
        );
      }

      if (error.type == DioExceptionType.connectionTimeout ||
          error.type == DioExceptionType.receiveTimeout ||
          error.type == DioExceptionType.sendTimeout) {
        return NotionApiFailure('Notion request timed out. Please try again.');
      }
    }

    return NotionApiFailure(error.toString());
  }

  @override
  Future<Either<NotionApiFailure, List<DatabaseModel>>> getDatabases() async {
    return Right([]);
  }

  @override
  Future<Either<NotionApiFailure, List<InsertPagesResponseModel>>>
  fetchWords() async {
    try {
      dev.log(
        'Querying Notion database',
        name: 'NotionDatabaseRemoteDataSource',
      );

      final requestBody = {
        'page_size': 100,
        'sorts': [
          {'timestamp': 'created_time', 'direction': 'descending'},
        ],
      };

      final response = await _dio.post<Map<String, dynamic>>(
        DatabaseConstants.databaseQueryUrl,
        data: requestBody,
      );

      dev.log(
        'Query response status: ${response.statusCode}',
        name: 'NotionDatabaseRemoteDataSource',
      );

      final data = response.data;
      if (data == null) {
        return Left(NotionApiFailure('Empty response from Notion API'));
      }

      final results = data['results'];
      if (results is! List) {
        return Left(
          NotionApiFailure('Invalid response format from Notion API'),
        );
      }

      final items = <InsertPagesResponseModel>[];
      for (final item in results) {
        if (item is Map<String, dynamic>) {
          try {
            items.add(InsertPagesResponseModel.fromJson(item));
          } catch (e) {
            dev.log(
              'Skipping item due to parse error',
              name: 'NotionDatabaseRemoteDataSource',
              error: e,
            );
          }
        }
      }

      dev.log(
        'Fetched ${items.length} words',
        name: 'NotionDatabaseRemoteDataSource',
      );
      return Right(items);
    } catch (e, stackTrace) {
      dev.log(
        'Error in fetchWords',
        name: 'NotionDatabaseRemoteDataSource',
        error: e,
        stackTrace: stackTrace,
      );
      return Left(_toFailure(e));
    }
  }

  static final List<String> _srsPropertyNames = [
    NotionPropertyConstants.ease,
    NotionPropertyConstants.interval,
    NotionPropertyConstants.repetitions,
    NotionPropertyConstants.lastReviewed,
    NotionPropertyConstants.nextReview,
  ];

  @override
  Future<Either<NotionApiFailure, List<ReviewCardModel>>>
  fetchReviewQueue() async {
    try {
      final propertyNames = await _getPropertyNames();
      final missingSrs = _srsPropertyNames
          .where((name) => !propertyNames.contains(name))
          .toList();
      if (missingSrs.isNotEmpty) {
        return Left(
          NotionApiFailure(
            'Review requires Notion columns: ${missingSrs.join(', ')}. '
            'Add them (Number: Ease, Interval, Repetitions; Date: LastReviewed, NextReview) to your database.',
          ),
        );
      }
      final hasNextReview = propertyNames.contains(
        NotionPropertyConstants.nextReview,
      );

      final fallbackBody = {
        'page_size': 50,
        'sorts': [
          {'timestamp': 'created_time', 'direction': 'descending'},
        ],
      };

      Response<Map<String, dynamic>> response;
      if (hasNextReview) {
        final nowIso = DateTime.now().toUtc().toIso8601String();
        final filteredBody = {
          'page_size': 50,
          'filter': {
            'or': [
              {
                'property': NotionPropertyConstants.nextReview,
                'date': {'on_or_before': nowIso},
              },
              {
                'property': NotionPropertyConstants.nextReview,
                'date': {'is_empty': true},
              },
            ],
          },
          'sorts': [
            {
              'property': NotionPropertyConstants.nextReview,
              'direction': 'ascending',
            },
          ],
        };
        try {
          response = await _dio.post<Map<String, dynamic>>(
            DatabaseConstants.databaseQueryUrl,
            data: filteredBody,
          );
        } catch (e) {
          dev.log(
            'Filtered review query failed, falling back to unfiltered',
            name: 'NotionDatabaseRemoteDataSource',
            error: e,
          );
          try {
            response = await _dio.post<Map<String, dynamic>>(
              DatabaseConstants.databaseQueryUrl,
              data: fallbackBody,
            );
          } catch (fallbackError) {
            return Left(_toFailure(fallbackError));
          }
        }
      } else {
        response = await _dio.post<Map<String, dynamic>>(
          DatabaseConstants.databaseQueryUrl,
          data: fallbackBody,
        );
      }

      final data = response.data;
      if (data == null) {
        return Left(NotionApiFailure('Empty response from Notion API'));
      }

      final results = data['results'];
      if (results is! List) {
        return Left(
          NotionApiFailure('Invalid response format from Notion API'),
        );
      }

      final items = <ReviewCardModel>[];
      for (final item in results) {
        if (item is Map<String, dynamic>) {
          try {
            items.add(ReviewCardModel.fromJson(item));
          } catch (e) {
            dev.log(
              'Skipping review item due to parse error',
              name: 'NotionDatabaseRemoteDataSource',
              error: e,
            );
          }
        }
      }

      return Right(items);
    } catch (e, stackTrace) {
      dev.log(
        'Error in fetchReviewQueue',
        name: 'NotionDatabaseRemoteDataSource',
        error: e,
        stackTrace: stackTrace,
      );
      return Left(_toFailure(e));
    }
  }

  @override
  Future<Either<NotionApiFailure, ReviewCardModel>> updateReviewState(
    String pageId,
    SrsState state,
  ) async {
    try {
      final propertyNames = await _getPropertyNames();
      final required = [
        NotionPropertyConstants.ease,
        NotionPropertyConstants.interval,
        NotionPropertyConstants.repetitions,
        NotionPropertyConstants.lastReviewed,
        NotionPropertyConstants.nextReview,
      ];
      final missing = required
          .where((name) => !propertyNames.contains(name))
          .toList();
      if (missing.isNotEmpty) {
        return Left(
          NotionApiFailure(
            'Review requires Notion columns: ${missing.join(', ')}. '
            'Add them (Number: Ease, Interval, Repetitions; Date: LastReviewed, NextReview) to your database.',
          ),
        );
      }

      final lastReviewed = state.lastReviewed?.toUtc().toIso8601String();
      final nextReview = state.nextReview?.toUtc().toIso8601String();
      final requestBody = {
        'properties': {
          NotionPropertyConstants.ease: {'number': state.ease},
          NotionPropertyConstants.interval: {'number': state.interval},
          NotionPropertyConstants.repetitions: {'number': state.repetitions},
          NotionPropertyConstants.lastReviewed: {
            'date': lastReviewed == null ? null : {'start': lastReviewed},
          },
          NotionPropertyConstants.nextReview: {
            'date': nextReview == null ? null : {'start': nextReview},
          },
        },
      };

      final response = await _dio.patch<Map<String, dynamic>>(
        DatabaseConstants.pageUrl(pageId),
        data: requestBody,
      );

      if (response.data == null) {
        return Left(NotionApiFailure('Empty response from Notion API'));
      }

      return Right(ReviewCardModel.fromJson(response.data!));
    } catch (e, stackTrace) {
      dev.log(
        'Error in updateReviewState',
        name: 'NotionDatabaseRemoteDataSource',
        error: e,
        stackTrace: stackTrace,
      );
      return Left(_toFailure(e));
    }
  }

  @override
  Future<Either<NotionApiFailure, List<InsertPagesResponseModel>>> insertRow(
    InsertRowParams params,
  ) async {
    try {
      dev.log(
        'Sending request to Notion API',
        name: 'NotionDatabaseRemoteDataSource',
      );
      dev.log(
        'Request data: ${params.toJson()}',
        name: 'NotionDatabaseRemoteDataSource',
      );

      final propertyNames = await _getPropertyNames();
      final nowIso = DateTime.now().toUtc().toIso8601String();
      final baseProperties = {
        NotionPropertyConstants.dictionary: {
          "title": [
            {
              "text": {"content": params.dictionary},
            },
          ],
        },
        NotionPropertyConstants.meaning: {
          "rich_text": [
            {
              "text": {"content": params.meaning},
            },
          ],
        },
        NotionPropertyConstants.context: {
          "rich_text": [
            {
              "text": {"content": params.context},
            },
          ],
        },
        NotionPropertyConstants.status: {
          "status": {"name": params.status.value},
        },
      };

      if (propertyNames.contains(NotionPropertyConstants.ease)) {
        baseProperties[NotionPropertyConstants.ease] = {"number": 2.5};
      }
      if (propertyNames.contains(NotionPropertyConstants.interval)) {
        baseProperties[NotionPropertyConstants.interval] = {"number": 0};
      }
      if (propertyNames.contains(NotionPropertyConstants.repetitions)) {
        baseProperties[NotionPropertyConstants.repetitions] = {"number": 0};
      }
      if (propertyNames.contains(NotionPropertyConstants.nextReview)) {
        baseProperties[NotionPropertyConstants.nextReview] = {
          "date": {"start": nowIso},
        };
      }

      final requestBody = {
        "parent": {"database_id": DatabaseConstants.databaseId},
        "properties": baseProperties,
      };

      dev.log(
        'Request body: $requestBody',
        name: 'NotionDatabaseRemoteDataSource',
      );

      final response = await _dio.post<Map<String, dynamic>>(
        DatabaseConstants.pagesUrl,
        data: requestBody,
      );

      dev.log(
        'Response status: ${response.statusCode}',
        name: 'NotionDatabaseRemoteDataSource',
      );
      dev.log(
        'Response data: ${response.data}',
        name: 'NotionDatabaseRemoteDataSource',
      );

      if (response.data == null) {
        dev.log(
          'Response data is null',
          name: 'NotionDatabaseRemoteDataSource',
          error: 'Empty response',
        );
        return Left(NotionApiFailure('Empty response from Notion API'));
      }

      try {
        final model = InsertPagesResponseModel.fromJson(response.data!);
        dev.log(
          'Successfully parsed response',
          name: 'NotionDatabaseRemoteDataSource',
        );
        return Right([model]);
      } catch (e, stackTrace) {
        dev.log(
          'Failed to parse response',
          name: 'NotionDatabaseRemoteDataSource',
          error: e,
          stackTrace: stackTrace,
        );
        return Left(NotionApiFailure('Failed to parse response: $e'));
      }
    } catch (e, stackTrace) {
      dev.log(
        'Error in insertRow',
        name: 'NotionDatabaseRemoteDataSource',
        error: e,
        stackTrace: stackTrace,
      );
      if (e is DioException && e.response?.data != null) {
        dev.log(
          'Dio error response',
          name: 'NotionDatabaseRemoteDataSource',
          error: e.response?.data,
        );
      }
      return Left(_toFailure(e));
    }
  }
}
