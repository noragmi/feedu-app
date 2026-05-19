// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:feedu/core/services/local_keys_service.dart' as _i591;
import 'package:feedu/features/manage_class_room/data/datasources/manage_class_room_remote_data_source.dart'
    as _i147;
import 'package:feedu/features/manage_class_room/data/repositories/manage_class_room_repository_data.dart'
    as _i54;
import 'package:feedu/features/manage_class_room/domain/repositories/classroom_repository.dart'
    as _i569;
import 'package:feedu/features/manage_class_room/domain/use_cases/classroom_use_case.dart'
    as _i1070;
import 'package:feedu/features/manage_class_room/presentation/cubit/manage_class_room_cubit.dart'
    as _i200;
import 'package:feedu/features/manage_class_room/sub/create_classroom/data/datasources/create_classroom_remote_data_source.dart'
    as _i763;
import 'package:feedu/features/manage_class_room/sub/create_classroom/data/repositories/create_classroom_repository_data.dart'
    as _i224;
import 'package:feedu/features/manage_class_room/sub/create_classroom/domain/repositories/create_classroom_repository_domain.dart'
    as _i456;
import 'package:feedu/features/manage_class_room/sub/create_classroom/domain/use_cases/create_classroom_use_case.dart'
    as _i627;
import 'package:feedu/features/manage_class_room/sub/create_classroom/presentation/cubit/create_classroom_cubit.dart'
    as _i907;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:supabase_flutter/supabase_flutter.dart' as _i454;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt initManageClassRoom({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.lazySingleton<_i147.BaseManageClassRoomRemoteDataSource>(
      () => _i147.ManageClassRoomRemoteDataSource(
        gh<_i591.LocalKeysService>(),
        gh<_i454.SupabaseClient>(),
      ),
    );
    gh.lazySingleton<_i763.BaseCreateClassroomRemoteDataSource>(
      () => _i763.CreateClassroomRemoteDataSource(
        gh<_i591.LocalKeysService>(),
        gh<_i454.SupabaseClient>(),
      ),
    );
    gh.lazySingleton<_i456.CreateClassroomRepositoryDomain>(
      () => _i224.CreateClassroomRepositoryData(
        gh<_i763.BaseCreateClassroomRemoteDataSource>(),
      ),
    );
    gh.lazySingleton<_i569.ClassroomRepository>(
      () => _i54.ManageClassRoomRepositoryData(
        gh<_i147.BaseManageClassRoomRemoteDataSource>(),
      ),
    );
    gh.lazySingleton<_i1070.ClassroomUseCase>(
      () => _i1070.ClassroomUseCase(gh<_i569.ClassroomRepository>()),
    );
    gh.factory<_i200.ManageClassRoomCubit>(
      () => _i200.ManageClassRoomCubit(gh<_i1070.ClassroomUseCase>()),
    );
    gh.lazySingleton<_i627.CreateClassroomUseCase>(
      () => _i627.CreateClassroomUseCase(
        gh<_i456.CreateClassroomRepositoryDomain>(),
      ),
    );
    gh.factory<_i907.CreateClassroomCubit>(
      () => _i907.CreateClassroomCubit(gh<_i627.CreateClassroomUseCase>()),
    );
    return this;
  }
}
