// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:feedu/core/services/local_keys_service.dart' as _i591;
import 'package:feedu/core/services/secure_supabase_storage.dart' as _i589;
import 'package:feedu/features/splash/data/datasources/splash_remote_data_source.dart'
    as _i464;
import 'package:feedu/features/splash/data/repositories/splash_repository_data.dart'
    as _i1003;
import 'package:feedu/features/splash/domain/repositories/splash_repository_domain.dart'
    as _i542;
import 'package:feedu/features/splash/domain/use_cases/splash_use_case.dart'
    as _i244;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt initSplash({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.lazySingleton<_i464.BaseSplashRemoteDataSource>(
      () => _i464.SplashRemoteDataSource(
        gh<_i591.LocalKeysService>(),
        gh<_i589.SecureSupabaseStorage>(),
      ),
    );
    gh.lazySingleton<_i542.SplashRepositoryDomain>(
      () => _i1003.SplashRepositoryData(gh<_i464.BaseSplashRemoteDataSource>()),
    );
    gh.lazySingleton<_i244.SplashUseCase>(
      () => _i244.SplashUseCase(gh<_i542.SplashRepositoryDomain>()),
    );
    return this;
  }
}
