// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:feedu/features/sub/request_message/data/datasources/request_message_remote_data_source.dart'
    as _i698;
import 'package:feedu/features/sub/request_message/data/repositories/request_message_repository_data.dart'
    as _i524;
import 'package:feedu/features/sub/request_message/domain/repositories/request_message_repository_domain.dart'
    as _i882;
import 'package:feedu/features/sub/request_message/domain/use_cases/request_message_use_case.dart'
    as _i801;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:supabase_flutter/supabase_flutter.dart' as _i454;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt initRequestMessageSub({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.lazySingleton<_i698.BaseRequestMessageRemoteDataSource>(
      () => _i698.RequestMessageRemoteDataSource(gh<_i454.SupabaseClient>()),
    );
    gh.lazySingleton<_i882.RequestMessageRepositoryDomain>(
      () => _i524.RequestMessageRepositoryData(
        gh<_i698.BaseRequestMessageRemoteDataSource>(),
      ),
    );
    gh.lazySingleton<_i801.RequestMessageUseCase>(
      () => _i801.RequestMessageUseCase(
        gh<_i882.RequestMessageRepositoryDomain>(),
      ),
    );
    return this;
  }
}
