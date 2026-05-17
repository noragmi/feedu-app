// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:feedu/core/services/mobile_scanner_service.dart' as _i31;
import 'package:feedu/features/sub/scanner_camera/data/datasources/scanner_camera_remote_data_source.dart'
    as _i705;
import 'package:feedu/features/sub/scanner_camera/data/repositories/scanner_camera_repository_data.dart'
    as _i188;
import 'package:feedu/features/sub/scanner_camera/domain/repositories/scanner_camera_repository_domain.dart'
    as _i365;
import 'package:feedu/features/sub/scanner_camera/domain/use_cases/scanner_camera_use_case.dart'
    as _i844;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:supabase_flutter/supabase_flutter.dart' as _i454;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt initScannerCameraSub({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.lazySingleton<_i705.BaseScannerCameraRemoteDataSource>(
      () => _i705.ScannerCameraRemoteDataSource(
        gh<_i454.SupabaseClient>(),
        service: gh<_i31.QrScannerService>(),
      ),
    );
    gh.lazySingleton<_i365.ScannerCameraRepositoryDomain>(
      () => _i188.ScannerCameraRepositoryData(
        gh<_i705.BaseScannerCameraRemoteDataSource>(),
      ),
    );
    gh.lazySingleton<_i844.ScannerCameraUseCase>(
      () =>
          _i844.ScannerCameraUseCase(gh<_i365.ScannerCameraRepositoryDomain>()),
    );
    return this;
  }
}
