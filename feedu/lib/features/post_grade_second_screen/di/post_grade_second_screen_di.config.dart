// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:feedu/core/services/local_keys_service.dart' as _i591;
import 'package:feedu/features/post_grade_second_screen/data/datasources/post_grade_second_screen_remote_data_source.dart'
    as _i566;
import 'package:feedu/features/post_grade_second_screen/data/repositories/post_grade_second_screen_repository_data.dart'
    as _i692;
import 'package:feedu/features/post_grade_second_screen/domain/repositories/post_grade_second_screen_repository_domain.dart'
    as _i909;
import 'package:feedu/features/post_grade_second_screen/domain/use_cases/post_grade_second_screen_use_case.dart'
    as _i448;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:supabase_flutter/supabase_flutter.dart' as _i454;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt initPostGradeSecondScreen({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.lazySingleton<_i566.BasePostGradeSecondScreenRemoteDataSource>(
      () => _i566.PostGradeSecondScreenRemoteDataSource(
        gh<_i591.LocalKeysService>(),
        gh<_i454.SupabaseClient>(),
      ),
    );
    gh.lazySingleton<_i909.PostGradeSecondScreenRepositoryDomain>(
      () => _i692.PostGradeSecondScreenRepositoryData(
        gh<_i566.BasePostGradeSecondScreenRemoteDataSource>(),
      ),
    );
    gh.lazySingleton<_i448.PostGradeSecondScreenUseCase>(
      () => _i448.PostGradeSecondScreenUseCase(
        gh<_i909.PostGradeSecondScreenRepositoryDomain>(),
      ),
    );
    return this;
  }
}
