import 'package:eng_dictionary_ai/core/error/failures.dart';
import 'package:eng_dictionary_ai/data/datasources/remote/notion_auth_remote_data_source.dart';
import 'package:eng_dictionary_ai/domain/entities/create_token_entity/create_token_entity.dart';
import 'package:eng_dictionary_ai/domain/repositories/notion_auth_repository.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: NotionAuthRepository)
class NotionAuthRepositoryImpl implements NotionAuthRepository {
  final NotionAuthRemoteDataSource remoteDataSource;

  NotionAuthRepositoryImpl({required this.remoteDataSource});
  
  @override
  Future<Either<NotionApiFailure, CreateTokenEntity>> createToken(String code) {
    // TODO: implement createToken
    throw UnimplementedError();
  }
  
  @override
  Future<void> revokeToken(String accessToken) {
    // TODO: implement revokeToken
    throw UnimplementedError();
  }

}