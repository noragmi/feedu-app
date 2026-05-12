// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:feedu/core/services/local_keys_service.dart' as _i591;
import 'package:feedu/features/instructor_notifications/data/datasources/instructor_notifications_remote_data_source.dart'
    as _i3;
import 'package:feedu/features/instructor_notifications/data/repositories/instructor_notifications_repository_data.dart'
    as _i902;
import 'package:feedu/features/instructor_notifications/domain/repositories/instructor_notifications_repository_domain.dart'
    as _i264;
import 'package:feedu/features/instructor_notifications/domain/use_cases/instructor_notifications_use_case.dart'
    as _i321;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:supabase_flutter/supabase_flutter.dart' as _i454;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt initInstructorNotifications({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.lazySingleton<_i3.BaseInstructorNotificationsRemoteDataSource>(
      () => _i3.InstructorNotificationsRemoteDataSource(
        gh<_i591.LocalKeysService>(),
        gh<_i454.SupabaseClient>(),
      ),
    );
    gh.lazySingleton<_i264.InstructorNotificationsRepositoryDomain>(
      () => _i902.InstructorNotificationsRepositoryData(
        gh<_i3.BaseInstructorNotificationsRemoteDataSource>(),
      ),
    );
    gh.lazySingleton<_i321.InstructorNotificationsUseCase>(
      () => _i321.InstructorNotificationsUseCase(
        gh<_i264.InstructorNotificationsRepositoryDomain>(),
      ),
    );
    return this;
  }
}
