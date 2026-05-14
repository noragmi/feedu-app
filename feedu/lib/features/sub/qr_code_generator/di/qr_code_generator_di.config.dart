// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:feedu/core/services/local_keys_service.dart' as _i591;
import 'package:feedu/features/sub/qr_code_generator/data/datasources/qr_code_generator_remote_data_source.dart'
    as _i19;
import 'package:feedu/features/sub/qr_code_generator/data/repositories/qr_code_generator_repository_data.dart'
    as _i935;
import 'package:feedu/features/sub/qr_code_generator/domain/repositories/qr_code_generator_repository_domain.dart'
    as _i32;
import 'package:feedu/features/sub/qr_code_generator/domain/use_cases/qr_code_generator_use_case.dart'
    as _i1031;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:supabase_flutter/supabase_flutter.dart' as _i454;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt initQrCodeGeneratorSub({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.lazySingleton<_i19.BaseQrCodeGeneratorRemoteDataSource>(
      () => _i19.QrCodeGeneratorRemoteDataSource(
        gh<_i591.LocalKeysService>(),
        gh<_i454.SupabaseClient>(),
      ),
    );
    gh.lazySingleton<_i32.QrCodeGeneratorRepositoryDomain>(
      () => _i935.QrCodeGeneratorRepositoryData(
        gh<_i19.BaseQrCodeGeneratorRemoteDataSource>(),
      ),
    );
    gh.lazySingleton<_i1031.QrCodeGeneratorUseCase>(
      () => _i1031.QrCodeGeneratorUseCase(
        gh<_i32.QrCodeGeneratorRepositoryDomain>(),
      ),
    );
    return this;
  }
}
