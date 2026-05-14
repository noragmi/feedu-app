// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:feedu/core/services/local_keys_service.dart' as _i591;
import 'package:feedu/features/student_navigation_screen/data/datasources/student_navigation_screen_remote_data_source.dart'
    as _i464;
import 'package:feedu/features/student_navigation_screen/data/repositories/student_navigation_screen_repository_data.dart'
    as _i186;
import 'package:feedu/features/student_navigation_screen/domain/repositories/student_navigation_screen_repository_domain.dart'
    as _i444;
import 'package:feedu/features/student_navigation_screen/domain/use_cases/student_navigation_screen_use_case.dart'
    as _i698;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:supabase_flutter/supabase_flutter.dart' as _i454;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt initStudentNavigationScreen({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.lazySingleton<_i464.BaseStudentNavigationScreenRemoteDataSource>(
      () => _i464.StudentNavigationScreenRemoteDataSource(
        gh<_i591.LocalKeysService>(),
        gh<_i454.SupabaseClient>(),
      ),
    );
    gh.lazySingleton<_i444.StudentNavigationScreenRepositoryDomain>(
      () => _i186.StudentNavigationScreenRepositoryData(
        gh<_i464.BaseStudentNavigationScreenRemoteDataSource>(),
      ),
    );
    gh.lazySingleton<_i698.StudentNavigationScreenUseCase>(
      () => _i698.StudentNavigationScreenUseCase(
        gh<_i444.StudentNavigationScreenRepositoryDomain>(),
      ),
    );
    return this;
  }
}
