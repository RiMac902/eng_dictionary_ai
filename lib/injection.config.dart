// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i361;
import 'package:flutter_secure_storage/flutter_secure_storage.dart' as _i558;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

import 'core/database/app_database.dart' as _i111;
import 'core/module/di_module.dart' as _i852;
import 'core/network/dio_clinet.dart' as _i273;
import 'core/services/notion_api_key_storage.dart' as _i1069;
import 'core/services/openai_service.dart' as _i262;
import 'data/datasources/local/local_words_data_source.dart' as _i768;
import 'data/datasources/remote/notion_auth_remote_data_source.dart' as _i194;
import 'data/datasources/remote/notion_database_remote_data_source.dart'
    as _i675;
import 'data/repositories/notion_auth_repository_impl.dart' as _i474;
import 'data/repositories/notion_database_repository_impl.dart' as _i224;
import 'data/repositories/vocabulary_repository_impl.dart' as _i735;
import 'domain/repositories/notion_auth_repository.dart' as _i176;
import 'domain/repositories/notion_database_repository.dart' as _i536;
import 'domain/repositories/vocabulary_repository.dart' as _i991;
import 'domain/usecases/notion_usecases/add_word_usecase.dart' as _i74;
import 'domain/usecases/notion_usecases/insert_row_usecase.dart' as _i310;
import 'domain/usecases/notion_usecases/translate_with_context_usecase.dart'
    as _i195;
import 'domain/usecases/review_usecases/get_review_queue_usecase.dart' as _i729;
import 'domain/usecases/review_usecases/rate_card_usecase.dart' as _i136;
import 'presentation/bloc/dictionary/dictionary_bloc.dart' as _i958;
import 'presentation/bloc/review/review_bloc.dart' as _i155;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final diModule = _$DiModule();
    gh.lazySingleton<_i111.AppDatabase>(() => _i111.AppDatabase());
    gh.lazySingleton<_i361.Dio>(() => diModule.dio);
    gh.lazySingleton<_i558.FlutterSecureStorage>(() => diModule.secureStorage);
    gh.lazySingleton<_i262.OpenAiService>(
      () => _i262.OpenAiService(gh<_i361.Dio>()),
    );
    gh.factory<_i768.LocalWordsDataSource>(
      () => _i768.LocalWordsDataSourceImpl(gh<_i111.AppDatabase>()),
    );
    gh.lazySingleton<_i1069.NotionApiKeyStorage>(
      () => _i1069.NotionApiKeyStorageImpl(gh<_i558.FlutterSecureStorage>()),
    );
    gh.factory<_i194.NotionAuthRemoteDataSource>(
      () => _i194.NotionAuthRemoteDataSourceImpl(dio: gh<_i361.Dio>()),
    );
    gh.factory<_i195.TranslateWithContextUseCase>(
      () => _i195.TranslateWithContextUseCase(gh<_i262.OpenAiService>()),
    );
    gh.singleton<_i273.DioClient>(
      () => _i273.DioClient(gh<_i1069.NotionApiKeyStorage>()),
    );
    gh.factory<_i675.NotionDatabaseRemoteDataSource>(
      () => _i675.NotionDatabaseRemoteDataSourceImpl(gh<_i273.DioClient>()),
    );
    gh.factory<_i176.NotionAuthRepository>(
      () => _i474.NotionAuthRepositoryImpl(
        remoteDataSource: gh<_i194.NotionAuthRemoteDataSource>(),
      ),
    );
    gh.factory<_i536.NotionDatabaseRepository>(
      () => _i224.NotionDatabaseRepositoryImpl(
        gh<_i675.NotionDatabaseRemoteDataSource>(),
      ),
    );
    gh.factory<_i991.VocabularyRepository>(
      () => _i735.VocabularyRepositoryImpl(
        gh<_i768.LocalWordsDataSource>(),
        gh<_i536.NotionDatabaseRepository>(),
      ),
    );
    gh.factory<_i310.InsertRowUseCase>(
      () => _i310.InsertRowUseCase(gh<_i536.NotionDatabaseRepository>()),
    );
    gh.factory<_i958.DictionaryBloc>(
      () => _i958.DictionaryBloc(
        gh<_i195.TranslateWithContextUseCase>(),
        gh<_i991.VocabularyRepository>(),
      ),
    );
    gh.factory<_i74.AddWordUseCase>(
      () => _i74.AddWordUseCase(
        gh<_i195.TranslateWithContextUseCase>(),
        gh<_i310.InsertRowUseCase>(),
      ),
    );
    gh.factory<_i729.GetReviewQueueUseCase>(
      () => _i729.GetReviewQueueUseCase(
        gh<_i991.VocabularyRepository>(),
        gh<_i262.OpenAiService>(),
      ),
    );
    gh.factory<_i136.RateCardUseCase>(
      () => _i136.RateCardUseCase(
        gh<_i991.VocabularyRepository>(),
        gh<_i262.OpenAiService>(),
      ),
    );
    gh.factory<_i155.ReviewBloc>(
      () => _i155.ReviewBloc(
        gh<_i729.GetReviewQueueUseCase>(),
        gh<_i136.RateCardUseCase>(),
      ),
    );
    return this;
  }
}

class _$DiModule extends _i852.DiModule {}
