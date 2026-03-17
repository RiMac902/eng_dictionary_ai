import 'package:dio/dio.dart';
import 'package:eng_dictionary_ai/core/error/failures.dart';
import 'package:eng_dictionary_ai/data/models/token_introspect_model/token_introspect_model.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/constants/api_constants.dart';
import '../../models/create_token_model/create_token_model.dart';

abstract interface class NotionAuthRemoteDataSource {
  Future<Either<NotionApiFailure, CreateTokenModel>> createToken(String code);
  Future<Either<NotionApiFailure, TokenIntrospectModel>> introspectToken(String accessToken);
  Future<void> revokeToken(String accessToken);
}

@Injectable(as: NotionAuthRemoteDataSource)
class NotionAuthRemoteDataSourceImpl implements NotionAuthRemoteDataSource {
  final Dio dio;

  NotionAuthRemoteDataSourceImpl({required this.dio});

  @override
  Future<Either<NotionApiFailure, CreateTokenModel>> createToken(String code) async {
    try {
      final response = await dio.post<Map<String, dynamic>>(
        '${ApiConstants.notionBaseUrl}/oauth/token',
        data: {
          'grant_type': 'authorization_code',
          'code': code,
          'redirect_uri': 'engdictionaryai://notion-auth',
        },
        options: Options(
          headers: {
            'Authorization': 'Basic ${ApiConstants.notionClientSecret}',
          },
        ),
      );

      if (response.statusCode == 200 && response.data != null) {
        return Right(CreateTokenModel.fromJson(response.data!));
      } else if (response.statusCode == 400 && response.data != null) {
        final error = NotionErrorModel.fromJson(response.data!);
        return Left(NotionApiFailure(error.error));
      } else {
        return Left(NotionApiFailure('Unexpected response: ${response.statusCode}'));
      }
    } on DioException catch (e) {
      if (e.response?.data != null) {
        final error = NotionErrorModel.fromJson(e.response!.data as Map<String, dynamic>);
        return Left(NotionApiFailure(error.error));
      }
      return Left(NotionApiFailure('Failed to authenticate: ${e.message}'));
    }
  }

  @override
  Future<void> revokeToken(String accessToken) async {
    try {
      final response = await dio.post(
        '${ApiConstants.notionBaseUrl}/oauth/revoke',
        data: {
          'token': accessToken,
        },
        options: Options(
          headers: {
            'Authorization': 'Basic ${ApiConstants.notionClientSecret}',
          },
        ),
      );

      if (response.statusCode != 200) {
        if (response.data != null) {
          final error = NotionErrorModel.fromJson(response.data);
          throw Exception('${error.error}: ${error.errorDescription}');
        }
        throw Exception('Failed to revoke token: ${response.statusCode}');
      }
    } on DioException catch (e) {
      if (e.response?.data != null) {
        final error = NotionErrorModel.fromJson(e.response!.data as Map<String, dynamic>);
        throw Exception('${error.error}: ${error.errorDescription}');
      }
      throw Exception('Failed to revoke token: ${e.message}');
    }
  }
  
 @override
  Future<Either<NotionApiFailure, TokenIntrospectModel>> introspectToken(String accessToken) async {
    try {
      final response = await dio.post<Map<String, dynamic>>(
        '${ApiConstants.notionBaseUrl}/oauth/introspect',
        data: {'token': accessToken},
        options: Options(
          headers: {
            'Authorization': 'Basic ${ApiConstants.notionClientSecret}',
            'Notion-Version': ApiConstants.notionVersion,
            'Content-Type': 'application/json',
          },
        ),
      );

      if (response.statusCode == 200 && response.data != null) {
        return Right(TokenIntrospectModel.fromJson(response.data!));
      } else if (response.statusCode == 400 && response.data != null) {
        final error = NotionErrorModel.fromJson(response.data!);
        return Left(NotionApiFailure(error.error));
      } else {
        return Left(NotionApiFailure('Unexpected response: ${response.statusCode}'));
      }
    } on DioException catch (e) {
      if (e.response?.data != null) {
        final error = NotionErrorModel.fromJson(e.response!.data as Map<String, dynamic>);
        return Left(NotionApiFailure(error.error));
      }
      return Left(NotionApiFailure('Failed to introspect token: ${e.message}'));
    }
  }

} 