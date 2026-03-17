import 'package:eng_dictionary_ai/domain/entities/create_token_entity/create_token_entity.dart';

import '../../core/error/failures.dart';
import 'package:fpdart/fpdart.dart';

abstract interface class NotionAuthRepository {
  Future<Either<NotionApiFailure, CreateTokenEntity>> createToken(String code);
  Future<void> revokeToken(String accessToken);
}