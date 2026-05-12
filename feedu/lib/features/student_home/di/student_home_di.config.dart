// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:feedu/core/services/local_keys_service.dart' as _i591;
import 'package:feedu/features/student_home/data/datasources/student_home_remote_data_source.dart'
    as _i675;
import 'package:feedu/features/student_home/data/repositories/student_home_repository_data.dart'
    as _i513;
import 'package:feedu/features/student_home/domain/repositories/student_home_repository_domain.dart'
    as _i437;
import 'package:feedu/features/student_home/domain/use_cases/student_home_use_case.dart'
    as _i126;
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
    gh.lazySingleton<_i675.BaseStudentHomeRemoteDataSource>(
      () => _i675.StudentHomeRemoteDataSource(
        gh<_i591.LocalKeysService>(),
        gh<_i454.SupabaseClient>(),
      ),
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
