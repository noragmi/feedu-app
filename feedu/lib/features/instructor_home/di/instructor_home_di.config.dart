// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:feedu/core/services/local_keys_service.dart' as _i591;
import 'package:feedu/features/instructor_home/data/datasources/instructor_home_remote_data_source.dart'
    as _i983;
import 'package:feedu/features/instructor_home/data/repositories/instructor_home_repository_data.dart'
    as _i752;
import 'package:feedu/features/instructor_home/domain/repositories/instructor_home_repository_domain.dart'
    as _i249;
import 'package:feedu/features/instructor_home/domain/use_cases/instructor_home_use_case.dart'
    as _i440;
import 'package:feedu/features/instructor_home/sub/manage_classroom/data/datasources/manage_classroom_remote_data_source.dart'
    as _i275;
import 'package:feedu/features/instructor_home/sub/manage_classroom/data/repositories/manage_classroom_repository_data.dart'
    as _i580;
import 'package:feedu/features/instructor_home/sub/manage_classroom/domain/repositories/manage_classroom_repository_domain.dart'
    as _i731;
import 'package:feedu/features/instructor_home/sub/manage_classroom/domain/use_cases/manage_classroom_use_case.dart'
    as _i993;
import 'package:feedu/features/instructor_home/sub/post_alert/data/datasources/post_alert_remote_data_source.dart'
    as _i802;
import 'package:feedu/features/instructor_home/sub/post_alert/data/repositories/post_alert_repository_data.dart'
    as _i273;
import 'package:feedu/features/instructor_home/sub/post_alert/domain/repositories/post_alert_repository_domain.dart'
    as _i281;
import 'package:feedu/features/instructor_home/sub/post_alert/domain/use_cases/post_alert_use_case.dart'
    as _i845;
import 'package:feedu/features/instructor_home/sub/post_grade/data/datasources/post_grade_remote_data_source.dart'
    as _i805;
import 'package:feedu/features/instructor_home/sub/post_grade/data/repositories/post_grade_repository_data.dart'
    as _i947;
import 'package:feedu/features/instructor_home/sub/post_grade/domain/repositories/post_grade_repository_domain.dart'
    as _i1068;
import 'package:feedu/features/instructor_home/sub/post_grade/domain/use_cases/post_grade_use_case.dart'
    as _i820;
import 'package:feedu/features/instructor_home/sub/post_task/data/datasources/post_task_remote_data_source.dart'
    as _i817;
import 'package:feedu/features/instructor_home/sub/post_task/data/repositories/post_task_repository_data.dart'
    as _i766;
import 'package:feedu/features/instructor_home/sub/post_task/domain/repositories/post_task_repository_domain.dart'
    as _i836;
import 'package:feedu/features/instructor_home/sub/post_task/domain/use_cases/post_task_use_case.dart'
    as _i527;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:supabase_flutter/supabase_flutter.dart' as _i454;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt initInstructorHome({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.lazySingleton<_i817.BasePostTaskRemoteDataSource>(
      () => _i817.PostTaskRemoteDataSource(
        gh<_i591.LocalKeysService>(),
        gh<_i454.SupabaseClient>(),
      ),
    );
    gh.lazySingleton<_i836.PostTaskRepositoryDomain>(
      () => _i766.PostTaskRepositoryData(
        gh<_i817.BasePostTaskRemoteDataSource>(),
      ),
    );
    gh.lazySingleton<_i983.BaseInstructorHomeRemoteDataSource>(
      () => _i983.InstructorHomeRemoteDataSource(
        gh<_i591.LocalKeysService>(),
        gh<_i454.SupabaseClient>(),
      ),
    );
    gh.lazySingleton<_i275.BaseManageClassroomRemoteDataSource>(
      () => _i275.ManageClassroomRemoteDataSource(
        gh<_i591.LocalKeysService>(),
        gh<_i454.SupabaseClient>(),
      ),
    );
    gh.lazySingleton<_i802.BasePostAlertRemoteDataSource>(
      () => _i802.PostAlertRemoteDataSource(
        gh<_i591.LocalKeysService>(),
        gh<_i454.SupabaseClient>(),
      ),
    );
    gh.lazySingleton<_i249.InstructorHomeRepositoryDomain>(
      () => _i752.InstructorHomeRepositoryData(
        gh<_i983.BaseInstructorHomeRemoteDataSource>(),
      ),
    );
    gh.lazySingleton<_i805.BasePostGradeRemoteDataSource>(
      () => _i805.PostGradeRemoteDataSource(
        gh<_i591.LocalKeysService>(),
        gh<_i454.SupabaseClient>(),
      ),
    );
    gh.lazySingleton<_i440.InstructorHomeUseCase>(
      () => _i440.InstructorHomeUseCase(
        gh<_i249.InstructorHomeRepositoryDomain>(),
      ),
    );
    gh.lazySingleton<_i1068.PostGradeRepositoryDomain>(
      () => _i947.PostGradeRepositoryData(
        gh<_i805.BasePostGradeRemoteDataSource>(),
      ),
    );
    gh.lazySingleton<_i731.ManageClassroomRepositoryDomain>(
      () => _i580.ManageClassroomRepositoryData(
        gh<_i275.BaseManageClassroomRemoteDataSource>(),
      ),
    );
    gh.lazySingleton<_i820.PostGradeUseCase>(
      () => _i820.PostGradeUseCase(gh<_i1068.PostGradeRepositoryDomain>()),
    );
    gh.lazySingleton<_i281.PostAlertRepositoryDomain>(
      () => _i273.PostAlertRepositoryData(
        gh<_i802.BasePostAlertRemoteDataSource>(),
      ),
    );
    gh.lazySingleton<_i527.PostTaskUseCase>(
      () => _i527.PostTaskUseCase(gh<_i836.PostTaskRepositoryDomain>()),
    );
    gh.lazySingleton<_i993.ManageClassroomUseCase>(
      () => _i993.ManageClassroomUseCase(
        gh<_i731.ManageClassroomRepositoryDomain>(),
      ),
    );
    gh.lazySingleton<_i845.PostAlertUseCase>(
      () => _i845.PostAlertUseCase(gh<_i281.PostAlertRepositoryDomain>()),
    );
    return this;
  }
}
