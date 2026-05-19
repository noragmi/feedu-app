// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:feedu/core/services/local_keys_service.dart' as _i591;
import 'package:feedu/features/post_grade_third_screen/data/datasources/post_grade_third_screen_remote_data_source.dart'
    as _i985;
import 'package:feedu/features/post_grade_third_screen/data/repositories/post_grade_third_screen_repository_data.dart'
    as _i472;
import 'package:feedu/features/post_grade_third_screen/domain/repositories/post_grade_third_screen_repository_domain.dart'
    as _i528;
import 'package:feedu/features/post_grade_third_screen/domain/use_cases/post_grade_third_screen_use_case.dart'
    as _i38;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:supabase_flutter/supabase_flutter.dart' as _i454;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt initPostGradeThirdScreen({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.lazySingleton<_i985.BasePostGradeThirdScreenRemoteDataSource>(
      () => _i985.PostGradeThirdScreenRemoteDataSource(
        gh<_i591.LocalKeysService>(),
        gh<_i454.SupabaseClient>(),
      ),
    );
    gh.lazySingleton<_i528.PostGradeThirdScreenRepositoryDomain>(
      () => _i472.PostGradeThirdScreenRepositoryData(
        gh<_i985.BasePostGradeThirdScreenRemoteDataSource>(),
      ),
    );
    gh.lazySingleton<_i38.PostGradeThirdScreenUseCase>(
      () => _i38.PostGradeThirdScreenUseCase(
        gh<_i528.PostGradeThirdScreenRepositoryDomain>(),
      ),
    );
    return this;
  }
}
