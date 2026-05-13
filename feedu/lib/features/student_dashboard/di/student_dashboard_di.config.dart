// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:feedu/core/services/local_keys_service.dart' as _i591;
import 'package:feedu/features/student_dashboard/data/datasources/student_dashboard_remote_data_source.dart'
    as _i709;
import 'package:feedu/features/student_dashboard/data/repositories/student_dashboard_repository_data.dart'
    as _i486;
import 'package:feedu/features/student_dashboard/domain/repositories/student_dashboard_repository_domain.dart'
    as _i684;
import 'package:feedu/features/student_dashboard/domain/use_cases/student_dashboard_use_case.dart'
    as _i272;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:supabase_flutter/supabase_flutter.dart' as _i454;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt initStudentDashboard({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.lazySingleton<_i709.BaseStudentDashboardRemoteDataSource>(
      () => _i709.StudentDashboardRemoteDataSource(
        gh<_i591.LocalKeysService>(),
        gh<_i454.SupabaseClient>(),
      ),
    );
    gh.lazySingleton<_i684.StudentDashboardRepositoryDomain>(
      () => _i486.StudentDashboardRepositoryData(
        gh<_i709.BaseStudentDashboardRemoteDataSource>(),
      ),
    );
    gh.lazySingleton<_i272.StudentDashboardUseCase>(
      () => _i272.StudentDashboardUseCase(
        gh<_i684.StudentDashboardRepositoryDomain>(),
      ),
    );
    return this;
  }
}
