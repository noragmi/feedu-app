// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:feedu/core/services/mobile_scanner_service.dart' as _i31;
import 'package:feedu/features/sub/sacnner_camera/data/datasources/sacnner_camera_remote_data_source.dart'
    as _i986;
import 'package:feedu/features/sub/sacnner_camera/data/repositories/sacnner_camera_repository_data.dart'
    as _i612;
import 'package:feedu/features/sub/sacnner_camera/domain/repositories/sacnner_camera_repository_domain.dart'
    as _i381;
import 'package:feedu/features/sub/sacnner_camera/domain/use_cases/sacnner_camera_use_case.dart'
    as _i586;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:supabase_flutter/supabase_flutter.dart' as _i454;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt initSacnnerCameraSub({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.lazySingleton<_i986.BaseSacnnerCameraRemoteDataSource>(
      () => _i986.SacnnerCameraRemoteDataSource(
        gh<_i31.QrScannerService>(),
        gh<_i454.SupabaseClient>(),
      ),
    );
    gh.lazySingleton<_i381.SacnnerCameraRepositoryDomain>(
      () => _i612.SacnnerCameraRepositoryData(
        gh<_i986.BaseSacnnerCameraRemoteDataSource>(),
      ),
    );
    gh.lazySingleton<_i586.SacnnerCameraUseCase>(
      () =>
          _i586.SacnnerCameraUseCase(gh<_i381.SacnnerCameraRepositoryDomain>()),
    );
    return this;
  }
}
