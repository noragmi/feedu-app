// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:feedu/core/services/local_keys_service.dart' as _i591;
import 'package:feedu/core/services/student-dashboard_service.dart' as _i766;
import 'package:feedu/features/dashboard_instructor/data/datasources/dashboard_instructor_remote_data_source.dart'
    as _i560;
import 'package:feedu/features/dashboard_instructor/data/repositories/dashboard_instructor_repository_data.dart'
    as _i808;
import 'package:feedu/features/dashboard_instructor/domain/repositories/dashboard_instructor_repository_domain.dart'
    as _i627;
import 'package:feedu/features/dashboard_instructor/domain/use_cases/dashboard_instructor_use_case.dart'
    as _i204;
import 'package:feedu/features/dashboard_instructor/sub/grade_student/data/datasources/grade_student_remote_data_source.dart'
    as _i1047;
import 'package:feedu/features/dashboard_instructor/sub/grade_student/data/repositories/grade_student_repository_data.dart'
    as _i498;
import 'package:feedu/features/dashboard_instructor/sub/grade_student/domain/repositories/grade_student_repository_domain.dart'
    as _i857;
import 'package:feedu/features/dashboard_instructor/sub/grade_student/domain/use_cases/grade_student_use_case.dart'
    as _i441;
import 'package:feedu/features/dashboard_instructor/sub/performance/data/datasources/performance_remote_data_source.dart'
    as _i520;
import 'package:feedu/features/dashboard_instructor/sub/performance/data/repositories/performance_repository_data.dart'
    as _i634;
import 'package:feedu/features/dashboard_instructor/sub/performance/domain/repositories/performance_repository_domain.dart'
    as _i824;
import 'package:feedu/features/dashboard_instructor/sub/performance/domain/use_cases/performance_use_case.dart'
    as _i792;
import 'package:feedu/features/dashboard_instructor/sub/skill_breakdown/data/datasources/skill_breakdown_remote_data_source.dart'
    as _i616;
import 'package:feedu/features/dashboard_instructor/sub/skill_breakdown/data/repositories/skill_breakdown_repository_data.dart'
    as _i271;
import 'package:feedu/features/dashboard_instructor/sub/skill_breakdown/domain/repositories/skill_breakdown_repository_domain.dart'
    as _i241;
import 'package:feedu/features/dashboard_instructor/sub/skill_breakdown/domain/use_cases/skill_breakdown_use_case.dart'
    as _i290;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:supabase_flutter/supabase_flutter.dart' as _i454;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt initDashboardInstructor({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.lazySingleton<_i1047.BaseGradeStudentRemoteDataSource>(
      () => _i1047.GradeStudentRemoteDataSource(
        gh<_i591.LocalKeysService>(),
        gh<_i454.SupabaseClient>(),
      ),
    );
    gh.lazySingleton<_i520.BasePerformanceRemoteDataSource>(
      () => _i520.PerformanceRemoteDataSource(
        gh<_i454.SupabaseClient>(),
        gh<_i766.StudentDashboardService>(),
      ),
    );
    gh.lazySingleton<_i857.GradeStudentRepositoryDomain>(
      () => _i498.GradeStudentRepositoryData(
        gh<_i1047.BaseGradeStudentRemoteDataSource>(),
      ),
    );
    gh.lazySingleton<_i616.BaseSkillBreakdownRemoteDataSource>(
      () => _i616.SkillBreakdownRemoteDataSource(
        gh<_i591.LocalKeysService>(),
        gh<_i454.SupabaseClient>(),
      ),
    );
    gh.lazySingleton<_i560.BaseDashboardInstructorRemoteDataSource>(
      () => _i560.DashboardInstructorRemoteDataSource(
        gh<_i591.LocalKeysService>(),
        gh<_i454.SupabaseClient>(),
      ),
    );
    gh.lazySingleton<_i627.DashboardInstructorRepositoryDomain>(
      () => _i808.DashboardInstructorRepositoryData(
        gh<_i560.BaseDashboardInstructorRemoteDataSource>(),
      ),
    );
    gh.lazySingleton<_i441.GradeStudentUseCase>(
      () => _i441.GradeStudentUseCase(gh<_i857.GradeStudentRepositoryDomain>()),
    );
    gh.lazySingleton<_i824.PerformanceRepositoryDomain>(
      () => _i634.PerformanceRepositoryData(
        gh<_i520.BasePerformanceRemoteDataSource>(),
      ),
    );
    gh.lazySingleton<_i204.DashboardInstructorUseCase>(
      () => _i204.DashboardInstructorUseCase(
        gh<_i627.DashboardInstructorRepositoryDomain>(),
      ),
    );
    gh.lazySingleton<_i241.SkillBreakdownRepositoryDomain>(
      () => _i271.SkillBreakdownRepositoryData(
        gh<_i616.BaseSkillBreakdownRemoteDataSource>(),
      ),
    );
    gh.lazySingleton<_i290.SkillBreakdownUseCase>(
      () => _i290.SkillBreakdownUseCase(
        gh<_i241.SkillBreakdownRepositoryDomain>(),
      ),
    );
    gh.lazySingleton<_i792.PerformanceUseCase>(
      () => _i792.PerformanceUseCase(gh<_i824.PerformanceRepositoryDomain>()),
    );
    return this;
  }
}
