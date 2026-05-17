// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:feedu/core/services/local_keys_service.dart' as _i591;
import 'package:feedu/core/services/user_service.dart' as _i452;
import 'package:feedu/features/student_home/data/datasources/student_home_remote_data_source.dart'
    as _i675;
import 'package:feedu/features/student_home/data/repositories/student_home_repository_data.dart'
    as _i513;
import 'package:feedu/features/student_home/domain/repositories/student_home_repository_domain.dart'
    as _i437;
import 'package:feedu/features/student_home/domain/use_cases/student_home_use_case.dart'
    as _i126;
import 'package:feedu/features/student_home/sub/latest_tasks/data/datasources/latest_tasks_remote_data_source.dart'
    as _i150;
import 'package:feedu/features/student_home/sub/latest_tasks/data/repositories/latest_tasks_repository_data.dart'
    as _i620;
import 'package:feedu/features/student_home/sub/latest_tasks/domain/repositories/latest_tasks_repository_domain.dart'
    as _i919;
import 'package:feedu/features/student_home/sub/latest_tasks/domain/use_cases/latest_tasks_use_case.dart'
    as _i680;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:supabase_flutter/supabase_flutter.dart' as _i454;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt initStudentHome({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.lazySingleton<_i150.BaseLatestTasksRemoteDataSource>(
      () => _i150.LatestTasksRemoteDataSource(
        gh<_i454.SupabaseClient>(),
        gh<_i452.UserService>(),
      ),
    );
    gh.lazySingleton<_i675.BaseStudentHomeRemoteDataSource>(
      () => _i675.StudentHomeRemoteDataSource(
        gh<_i591.LocalKeysService>(),
        gh<_i454.SupabaseClient>(),
      ),
    );
    gh.lazySingleton<_i919.LatestTasksRepositoryDomain>(
      () => _i620.LatestTasksRepositoryData(
        gh<_i150.BaseLatestTasksRemoteDataSource>(),
      ),
    );
    gh.lazySingleton<_i680.LatestTasksUseCase>(
      () => _i680.LatestTasksUseCase(gh<_i919.LatestTasksRepositoryDomain>()),
    );
    gh.lazySingleton<_i437.StudentHomeRepositoryDomain>(
      () => _i513.StudentHomeRepositoryData(
        gh<_i675.BaseStudentHomeRemoteDataSource>(),
      ),
    );
    gh.lazySingleton<_i126.StudentHomeUseCase>(
      () => _i126.StudentHomeUseCase(gh<_i437.StudentHomeRepositoryDomain>()),
    );
    return this;
  }
}
