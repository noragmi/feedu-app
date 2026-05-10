// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:feedu/core/services/local_keys_service.dart' as _i591;
import 'package:feedu/features/instructor_settings/data/datasources/instructor_settings_remote_data_source.dart'
    as _i244;
import 'package:feedu/features/instructor_settings/data/repositories/instructor_settings_repository_data.dart'
    as _i108;
import 'package:feedu/features/instructor_settings/domain/repositories/instructor_settings_repository_domain.dart'
    as _i175;
import 'package:feedu/features/instructor_settings/domain/use_cases/instructor_settings_use_case.dart'
    as _i363;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:supabase_flutter/supabase_flutter.dart' as _i454;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt initInstructorSettings({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.lazySingleton<_i244.BaseInstructorSettingsRemoteDataSource>(
      () => _i244.InstructorSettingsRemoteDataSource(
        gh<_i591.LocalKeysService>(),
        gh<_i454.SupabaseClient>(),
      ),
    );
    gh.lazySingleton<_i175.InstructorSettingsRepositoryDomain>(
      () => _i108.InstructorSettingsRepositoryData(
        gh<_i244.BaseInstructorSettingsRemoteDataSource>(),
      ),
    );
    gh.lazySingleton<_i363.InstructorSettingsUseCase>(
      () => _i363.InstructorSettingsUseCase(
        gh<_i175.InstructorSettingsRepositoryDomain>(),
      ),
    );
    return this;
  }
}
