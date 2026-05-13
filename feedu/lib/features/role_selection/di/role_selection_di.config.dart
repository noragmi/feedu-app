// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:feedu/core/services/local_keys_service.dart' as _i591;
import 'package:feedu/features/role_selection/data/datasources/role_selection_remote_data_source.dart'
    as _i986;
import 'package:feedu/features/role_selection/data/repositories/role_selection_repository_data.dart'
    as _i244;
import 'package:feedu/features/role_selection/domain/repositories/role_selection_repository_domain.dart'
    as _i1067;
import 'package:feedu/features/role_selection/domain/use_cases/role_selection_use_case.dart'
    as _i890;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:supabase_flutter/supabase_flutter.dart' as _i454;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt initRoleSelection({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.lazySingleton<_i986.BaseRoleSelectionRemoteDataSource>(
      () => _i986.RoleSelectionRemoteDataSource(
        gh<_i591.LocalKeysService>(),
        gh<_i454.SupabaseClient>(),
      ),
    );
    gh.lazySingleton<_i1067.RoleSelectionRepositoryDomain>(
      () => _i244.RoleSelectionRepositoryData(
        gh<_i986.BaseRoleSelectionRemoteDataSource>(),
      ),
    );
    gh.lazySingleton<_i890.RoleSelectionUseCase>(
      () => _i890.RoleSelectionUseCase(
        gh<_i1067.RoleSelectionRepositoryDomain>(),
      ),
    );
    return this;
  }
}
