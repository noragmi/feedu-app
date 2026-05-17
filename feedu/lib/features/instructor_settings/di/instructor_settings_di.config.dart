// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:feedu/core/services/user_service.dart' as _i452;
import 'package:feedu/features/instructor_settings/data/datasources/instructor_settings_remote_data_source.dart'
    as _i244;
import 'package:feedu/features/instructor_settings/data/repositories/instructor_settings_repository_data.dart'
    as _i108;
import 'package:feedu/features/instructor_settings/domain/repositories/instructor_settings_repository.dart'
    as _i756;
import 'package:feedu/features/instructor_settings/domain/use_cases/instructor_settings_use_case.dart'
    as _i363;
import 'package:feedu/features/instructor_settings/presentation/cubit/instructor_settings_cubit.dart'
    as _i534;
import 'package:feedu/features/instructor_settings/sub/preferences/data/datasources/preferences_local_data_source.dart'
    as _i850;
import 'package:feedu/features/instructor_settings/sub/preferences/data/repositories/preferences_repository_data.dart'
    as _i977;
import 'package:feedu/features/instructor_settings/sub/preferences/domain/repositories/preferences_repository.dart'
    as _i311;
import 'package:feedu/features/instructor_settings/sub/preferences/domain/use_cases/preferences_use_case.dart'
    as _i966;
import 'package:feedu/features/instructor_settings/sub/preferences/presentation/cubit/preferences_cubit.dart'
    as _i1001;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt initInstructorSettings({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.lazySingleton<_i850.BasePreferencesLocalDataSource>(
      () => _i850.PreferencesLocalDataSource(),
    );
    gh.lazySingleton<_i311.PreferencesRepository>(
      () => _i977.PreferencesRepositoryData(
        gh<_i850.BasePreferencesLocalDataSource>(),
      ),
    );
    gh.lazySingleton<_i244.BaseInstructorSettingsRemoteDataSource>(
      () => _i244.InstructorSettingsRemoteDataSource(gh<_i452.UserService>()),
    );
    gh.lazySingleton<_i756.InstructorSettingsRepository>(
      () => _i108.InstructorSettingsRepositoryData(
        gh<_i244.BaseInstructorSettingsRemoteDataSource>(),
      ),
    );
    gh.lazySingleton<_i966.PreferencesUseCase>(
      () => _i966.PreferencesUseCase(gh<_i311.PreferencesRepository>()),
    );
    gh.lazySingleton<_i1001.PreferencesCubit>(
      () => _i1001.PreferencesCubit(gh<_i966.PreferencesUseCase>()),
    );
    gh.lazySingleton<_i363.InstructorSettingsUseCase>(
      () => _i363.InstructorSettingsUseCase(
        gh<_i756.InstructorSettingsRepository>(),
      ),
    );
    gh.lazySingleton<_i534.InstructorSettingsCubit>(
      () =>
          _i534.InstructorSettingsCubit(gh<_i363.InstructorSettingsUseCase>()),
    );
    return this;
  }
}
