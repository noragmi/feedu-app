// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:feedu/core/services/local_keys_service.dart' as _i591;
import 'package:feedu/features/sub/cardinfodashboard/data/datasources/cardinfodashboard_remote_data_source.dart'
    as _i28;
import 'package:feedu/features/sub/cardinfodashboard/data/repositories/cardinfodashboard_repository_data.dart'
    as _i273;
import 'package:feedu/features/sub/cardinfodashboard/domain/repositories/cardinfodashboard_repository_domain.dart'
    as _i111;
import 'package:feedu/features/sub/cardinfodashboard/domain/use_cases/cardinfodashboard_use_case.dart'
    as _i917;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:supabase_flutter/supabase_flutter.dart' as _i454;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt initCardinfodashboardSub({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.lazySingleton<_i28.BaseCardinfodashboardRemoteDataSource>(
      () => _i28.CardinfodashboardRemoteDataSource(
        gh<_i591.LocalKeysService>(),
        gh<_i454.SupabaseClient>(),
      ),
    );
    gh.lazySingleton<_i111.CardinfodashboardRepositoryDomain>(
      () => _i273.CardinfodashboardRepositoryData(
        gh<_i28.BaseCardinfodashboardRemoteDataSource>(),
      ),
    );
    gh.lazySingleton<_i917.CardinfodashboardUseCase>(
      () => _i917.CardinfodashboardUseCase(
        gh<_i111.CardinfodashboardRepositoryDomain>(),
      ),
    );
    return this;
  }
}
