// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:feedu/core/services/local_keys_service.dart' as _i591;
import 'package:feedu/features/navigation_screen/data/datasources/navigation_screen_remote_data_source.dart'
    as _i56;
import 'package:feedu/features/navigation_screen/data/repositories/navigation_screen_repository_data.dart'
    as _i797;
import 'package:feedu/features/navigation_screen/domain/repositories/navigation_screen_repository_domain.dart'
    as _i429;
import 'package:feedu/features/navigation_screen/domain/use_cases/navigation_screen_use_case.dart'
    as _i744;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:supabase_flutter/supabase_flutter.dart' as _i454;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt initNavigationScreen({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.lazySingleton<_i56.BaseNavigationScreenRemoteDataSource>(
      () => _i56.NavigationScreenRemoteDataSource(
        gh<_i591.LocalKeysService>(),
        gh<_i454.SupabaseClient>(),
      ),
    );
    gh.lazySingleton<_i429.NavigationScreenRepositoryDomain>(
      () => _i797.NavigationScreenRepositoryData(
        gh<_i56.BaseNavigationScreenRemoteDataSource>(),
      ),
    );
    gh.lazySingleton<_i744.NavigationScreenUseCase>(
      () => _i744.NavigationScreenUseCase(
        gh<_i429.NavigationScreenRepositoryDomain>(),
      ),
    );
    return this;
  }
}
