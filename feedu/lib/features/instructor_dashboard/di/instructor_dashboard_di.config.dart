// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:feedu/core/services/local_keys_service.dart' as _i591;
import 'package:feedu/features/instructor_dashboard/data/datasources/instructor_dashboard_remote_data_source.dart'
    as _i915;
import 'package:feedu/features/instructor_dashboard/data/repositories/instructor_dashboard_repository_data.dart'
    as _i109;
import 'package:feedu/features/instructor_dashboard/domain/repositories/instructor_dashboard_repository_domain.dart'
    as _i1007;
import 'package:feedu/features/instructor_dashboard/domain/use_cases/instructor_dashboard_use_case.dart'
    as _i475;
import 'package:feedu/features/instructor_dashboard/sub/all_student_performance/data/datasources/all_student_performance_remote_data_source.dart'
    as _i886;
import 'package:feedu/features/instructor_dashboard/sub/all_student_performance/data/repositories/all_student_performance_repository_data.dart'
    as _i421;
import 'package:feedu/features/instructor_dashboard/sub/all_student_performance/domain/repositories/all_student_performance_repository_domain.dart'
    as _i432;
import 'package:feedu/features/instructor_dashboard/sub/all_student_performance/domain/use_cases/all_student_performance_use_case.dart'
    as _i217;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:supabase_flutter/supabase_flutter.dart' as _i454;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt initInstructorDashboard({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.lazySingleton<_i886.BaseAllStudentPerformanceRemoteDataSource>(
      () => _i886.AllStudentPerformanceRemoteDataSource(
        gh<_i591.LocalKeysService>(),
        gh<_i454.SupabaseClient>(),
      ),
    );
    gh.lazySingleton<_i915.BaseInstructorDashboardRemoteDataSource>(
      () => _i915.InstructorDashboardRemoteDataSource(
        gh<_i591.LocalKeysService>(),
        gh<_i454.SupabaseClient>(),
      ),
    );
    gh.lazySingleton<_i432.AllStudentPerformanceRepositoryDomain>(
      () => _i421.AllStudentPerformanceRepositoryData(
        gh<_i886.BaseAllStudentPerformanceRemoteDataSource>(),
      ),
    );
    gh.lazySingleton<_i217.AllStudentPerformanceUseCase>(
      () => _i217.AllStudentPerformanceUseCase(
        gh<_i432.AllStudentPerformanceRepositoryDomain>(),
      ),
    );
    gh.lazySingleton<_i1007.InstructorDashboardRepositoryDomain>(
      () => _i109.InstructorDashboardRepositoryData(
        gh<_i915.BaseInstructorDashboardRemoteDataSource>(),
      ),
    );
    gh.lazySingleton<_i475.InstructorDashboardUseCase>(
      () => _i475.InstructorDashboardUseCase(
        gh<_i1007.InstructorDashboardRepositoryDomain>(),
      ),
    );
    return this;
  }
}
