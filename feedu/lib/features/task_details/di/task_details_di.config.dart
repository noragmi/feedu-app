// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:feedu/core/services/local_keys_service.dart' as _i591;
import 'package:feedu/features/task_details/data/datasources/task_details_remote_data_source.dart'
    as _i691;
import 'package:feedu/features/task_details/data/repositories/task_details_repository_data.dart'
    as _i320;
import 'package:feedu/features/task_details/domain/repositories/task_details_repository_domain.dart'
    as _i920;
import 'package:feedu/features/task_details/domain/use_cases/task_details_use_case.dart'
    as _i343;
import 'package:feedu/features/task_details/sub/submit_task/data/datasources/submit_task_remote_data_source.dart'
    as _i136;
import 'package:feedu/features/task_details/sub/submit_task/data/repositories/submit_task_repository_data.dart'
    as _i850;
import 'package:feedu/features/task_details/sub/submit_task/domain/repositories/submit_task_repository_domain.dart'
    as _i695;
import 'package:feedu/features/task_details/sub/submit_task/domain/use_cases/submit_task_use_case.dart'
    as _i764;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:supabase_flutter/supabase_flutter.dart' as _i454;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt initTaskDetails({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.lazySingleton<_i136.BaseSubmitTaskRemoteDataSource>(
      () => _i136.SubmitTaskRemoteDataSource(
        gh<_i591.LocalKeysService>(),
        gh<_i454.SupabaseClient>(),
      ),
    );
    gh.lazySingleton<_i691.BaseTaskDetailsRemoteDataSource>(
      () => _i691.TaskDetailsRemoteDataSource(
        gh<_i591.LocalKeysService>(),
        gh<_i454.SupabaseClient>(),
      ),
    );
    gh.lazySingleton<_i695.SubmitTaskRepositoryDomain>(
      () => _i850.SubmitTaskRepositoryData(
        gh<_i136.BaseSubmitTaskRemoteDataSource>(),
      ),
    );
    gh.lazySingleton<_i920.TaskDetailsRepositoryDomain>(
      () => _i320.TaskDetailsRepositoryData(
        gh<_i691.BaseTaskDetailsRemoteDataSource>(),
      ),
    );
    gh.lazySingleton<_i764.SubmitTaskUseCase>(
      () => _i764.SubmitTaskUseCase(gh<_i695.SubmitTaskRepositoryDomain>()),
    );
    gh.lazySingleton<_i343.TaskDetailsUseCase>(
      () => _i343.TaskDetailsUseCase(gh<_i920.TaskDetailsRepositoryDomain>()),
    );
    return this;
  }
}
