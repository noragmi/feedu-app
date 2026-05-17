// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:feedu/core/services/local_keys_service.dart' as _i591;
import 'package:feedu/features/all_tasks/data/datasources/all_tasks_remote_data_source.dart'
    as _i608;
import 'package:feedu/features/all_tasks/data/repositories/all_tasks_repository_data.dart'
    as _i173;
import 'package:feedu/features/all_tasks/domain/repositories/all_tasks_repository_domain.dart'
    as _i1026;
import 'package:feedu/features/all_tasks/domain/use_cases/all_tasks_use_case.dart'
    as _i10;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:supabase_flutter/supabase_flutter.dart' as _i454;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt initAllTasks({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.lazySingleton<_i608.BaseAllTasksRemoteDataSource>(
      () => _i608.AllTasksRemoteDataSource(
        gh<_i591.LocalKeysService>(),
        gh<_i454.SupabaseClient>(),
      ),
    );
    gh.lazySingleton<_i1026.AllTasksRepositoryDomain>(
      () => _i173.AllTasksRepositoryData(
        gh<_i608.BaseAllTasksRemoteDataSource>(),
      ),
    );
    gh.lazySingleton<_i10.AllTasksUseCase>(
      () => _i10.AllTasksUseCase(gh<_i1026.AllTasksRepositoryDomain>()),
    );
    return this;
  }
}
