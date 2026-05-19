// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:feedu/core/services/local_keys_service.dart' as _i591;
import 'package:feedu/features/forget_password/data/datasources/forget_password_remote_data_source.dart'
    as _i134;
import 'package:feedu/features/forget_password/data/repositories/forget_password_repository_data.dart'
    as _i214;
import 'package:feedu/features/forget_password/domain/repositories/forgetpassword_repository_domain.dart'
    as _i717;
import 'package:feedu/features/forget_password/domain/use_cases/forgetpassword_use_case.dart'
    as _i446;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:supabase_flutter/supabase_flutter.dart' as _i454;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt initForgetPassword({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.lazySingleton<_i134.BaseForgetPasswordRemoteDataSource>(
      () => _i134.ForgetPasswordRemoteDataSource(
        gh<_i591.LocalKeysService>(),
        gh<_i454.SupabaseClient>(),
      ),
    );
    gh.lazySingleton<_i717.ForgetPasswordRepositoryDomain>(
      () => _i214.ForgetPasswordRepositoryData(
        gh<_i134.BaseForgetPasswordRemoteDataSource>(),
      ),
    );
    gh.lazySingleton<_i446.ForgetPasswordUseCase>(
      () => _i446.ForgetPasswordUseCase(
        gh<_i717.ForgetPasswordRepositoryDomain>(),
      ),
    );
    return this;
  }
}
