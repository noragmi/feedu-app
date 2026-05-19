// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:feedu/core/services/local_keys_service.dart' as _i591;
import 'package:feedu/features/student_notifications/data/datasources/student_notifications_remote_data_source.dart'
    as _i1064;
import 'package:feedu/features/student_notifications/data/repositories/student_notifications_repository_data.dart'
    as _i1023;
import 'package:feedu/features/student_notifications/domain/repositories/student_notifications_repository_domain.dart'
    as _i930;
import 'package:feedu/features/student_notifications/domain/use_cases/student_notifications_use_case.dart'
    as _i540;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:supabase_flutter/supabase_flutter.dart' as _i454;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt initStudentNotifications({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.lazySingleton<_i1064.BaseStudentNotificationsRemoteDataSource>(
      () => _i1064.StudentNotificationsRemoteDataSource(
        gh<_i591.LocalKeysService>(),
        gh<_i454.SupabaseClient>(),
      ),
    );
    gh.lazySingleton<_i930.StudentNotificationsRepositoryDomain>(
      () => _i1023.StudentNotificationsRepositoryData(
        gh<_i1064.BaseStudentNotificationsRemoteDataSource>(),
      ),
    );
    gh.lazySingleton<_i540.StudentNotificationsUseCase>(
      () => _i540.StudentNotificationsUseCase(
        gh<_i930.StudentNotificationsRepositoryDomain>(),
      ),
    );
    return this;
  }
}
