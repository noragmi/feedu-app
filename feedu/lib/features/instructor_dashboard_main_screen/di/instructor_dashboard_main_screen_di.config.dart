// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:feedu/core/services/student-dashboard_service.dart' as _i766;
import 'package:feedu/features/instructor_dashboard_main_screen/data/datasources/instructor_dashboard_main_screen_remote_data_source.dart'
    as _i500;
import 'package:feedu/features/instructor_dashboard_main_screen/data/repositories/instructor_dashboard_main_screen_repository_data.dart'
    as _i356;
import 'package:feedu/features/instructor_dashboard_main_screen/domain/repositories/instructor_dashboard_main_screen_repository_domain.dart'
    as _i9;
import 'package:feedu/features/instructor_dashboard_main_screen/domain/use_cases/instructor_dashboard_main_screen_use_case.dart'
    as _i8;
import 'package:feedu/features/instructor_dashboard_main_screen/sub/top_less_student/data/datasources/top_less_student_remote_data_source.dart'
    as _i92;
import 'package:feedu/features/instructor_dashboard_main_screen/sub/top_less_student/data/repositories/top_less_student_repository_data.dart'
    as _i829;
import 'package:feedu/features/instructor_dashboard_main_screen/sub/top_less_student/domain/repositories/top_less_student_repository_domain.dart'
    as _i348;
import 'package:feedu/features/instructor_dashboard_main_screen/sub/top_less_student/domain/use_cases/top_less_student_use_case.dart'
    as _i359;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:supabase_flutter/supabase_flutter.dart' as _i454;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt initInstructorDashboardMainScreen({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.lazySingleton<_i500.BaseInstructorDashboardMainScreenRemoteDataSource>(
      () => _i500.InstructorDashboardMainScreenRemoteDataSource(
        gh<_i454.SupabaseClient>(),
      ),
    );
    gh.lazySingleton<_i9.InstructorDashboardMainScreenRepositoryDomain>(
      () => _i356.InstructorDashboardMainScreenRepositoryData(
        gh<_i500.BaseInstructorDashboardMainScreenRemoteDataSource>(),
        dashboardService: gh<_i766.StudentDashboardService>(),
      ),
    );
    gh.lazySingleton<_i8.InstructorDashboardMainScreenUseCase>(
      () => _i8.InstructorDashboardMainScreenUseCase(
        gh<_i9.InstructorDashboardMainScreenRepositoryDomain>(),
      ),
    );
    gh.lazySingleton<_i92.BaseTopLessStudentRemoteDataSource>(
      () => _i92.TopLessStudentRemoteDataSource(
        gh<_i454.SupabaseClient>(),
        gh<_i766.StudentDashboardService>(),
      ),
    );
    gh.lazySingleton<_i348.TopLessStudentRepositoryDomain>(
      () => _i829.TopLessStudentRepositoryData(
        gh<_i92.BaseTopLessStudentRemoteDataSource>(),
      ),
    );
    gh.lazySingleton<_i359.TopLessStudentUseCase>(
      () => _i359.TopLessStudentUseCase(
        gh<_i348.TopLessStudentRepositoryDomain>(),
      ),
    );
    return this;
  }
}
