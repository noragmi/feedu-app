// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:feedu/core/services/local_keys_service.dart' as _i591;
import 'package:feedu/features/post_task_screen/data/datasources/post_task_screen_remote_data_source.dart'
    as _i59;
import 'package:feedu/features/post_task_screen/data/repositories/post_task_screen_repository_data.dart'
    as _i658;
import 'package:feedu/features/post_task_screen/domain/repositories/post_task_screen_repository_domain.dart'
    as _i364;
import 'package:feedu/features/post_task_screen/domain/use_cases/post_task_screen_use_case.dart'
    as _i737;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:supabase_flutter/supabase_flutter.dart' as _i454;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt initPostTaskScreen({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.lazySingleton<_i59.BasePostTaskScreenRemoteDataSource>(
      () => _i59.PostTaskScreenRemoteDataSource(
        gh<_i591.LocalKeysService>(),
        gh<_i454.SupabaseClient>(),
      ),
    );
    gh.lazySingleton<_i364.PostTaskScreenRepositoryDomain>(
      () => _i658.PostTaskScreenRepositoryData(
        gh<_i59.BasePostTaskScreenRemoteDataSource>(),
      ),
    );
    gh.lazySingleton<_i737.PostTaskScreenUseCase>(
      () => _i737.PostTaskScreenUseCase(
        gh<_i364.PostTaskScreenRepositoryDomain>(),
      ),
    );
    return this;
  }
}
