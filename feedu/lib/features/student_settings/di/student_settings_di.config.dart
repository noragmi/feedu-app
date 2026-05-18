// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:feedu/core/services/user_service.dart' as _i452;
import 'package:feedu/features/student_settings/data/datasources/student_settings_remote_data_source.dart'
    as _i5;
import 'package:feedu/features/student_settings/data/repositories/student_settings_repository_data.dart'
    as _i837;
import 'package:feedu/features/student_settings/domain/repositories/student_settings_repository.dart'
    as _i780;
import 'package:feedu/features/student_settings/domain/use_cases/student_settings_use_case.dart'
    as _i517;
import 'package:feedu/features/student_settings/presentation/cubit/student_settings_cubit.dart'
    as _i305;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt initStudentSettings({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.lazySingleton<_i5.BaseStudentSettingsRemoteDataSource>(
      () => _i5.StudentSettingsRemoteDataSource(gh<_i452.UserService>()),
    );
    gh.lazySingleton<_i780.StudentSettingsRepository>(
      () => _i837.StudentSettingsRepositoryData(
        gh<_i5.BaseStudentSettingsRemoteDataSource>(),
      ),
    );
    gh.lazySingleton<_i517.StudentSettingsUseCase>(
      () => _i517.StudentSettingsUseCase(gh<_i780.StudentSettingsRepository>()),
    );
    gh.lazySingleton<_i305.StudentSettingsCubit>(
      () => _i305.StudentSettingsCubit(gh<_i517.StudentSettingsUseCase>()),
    );
    return this;
  }
}
