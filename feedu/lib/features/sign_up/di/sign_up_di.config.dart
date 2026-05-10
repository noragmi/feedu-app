// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:feedu/core/services/local_keys_service.dart' as _i591;
import 'package:feedu/features/sign_up/data/datasources/sign_up_remote_data_source.dart'
    as _i531;
import 'package:feedu/features/sign_up/data/repositories/sign_up_repository_data.dart'
    as _i119;
import 'package:feedu/features/sign_up/domain/repositories/sign_up_repository_domain.dart'
    as _i9;
import 'package:feedu/features/sign_up/domain/use_cases/sign_up_use_case.dart'
    as _i415;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:supabase_flutter/supabase_flutter.dart' as _i454;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt initSignUp({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.lazySingleton<_i531.BaseSignUpRemoteDataSource>(
      () => _i531.SignUpRemoteDataSource(
        gh<_i591.LocalKeysService>(),
        gh<_i454.SupabaseClient>(),
      ),
    );
    gh.lazySingleton<_i9.SignUpRepositoryDomain>(
      () => _i119.SignUpRepositoryData(gh<_i531.BaseSignUpRemoteDataSource>()),
    );
    gh.lazySingleton<_i415.SignUpUseCase>(
      () => _i415.SignUpUseCase(gh<_i9.SignUpRepositoryDomain>()),
    );
    return this;
  }
}
