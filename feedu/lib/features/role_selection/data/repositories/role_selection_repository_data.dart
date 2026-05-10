
import 'package:injectable/injectable.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/network_exceptions.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/role_selection/domain/entities/role_selection_entity.dart';

import 'package:feedu/features/role_selection/data/datasources/role_selection_remote_data_source.dart';
import 'package:feedu/features/role_selection/data/models/role_selection_model.dart';
import 'package:feedu/features/role_selection/domain/repositories/role_selection_repository_domain.dart';

@LazySingleton(as: RoleSelectionRepositoryDomain)
class RoleSelectionRepositoryData implements RoleSelectionRepositoryDomain{
  final BaseRoleSelectionRemoteDataSource remoteDataSource;


  RoleSelectionRepositoryData(this.remoteDataSource);

@override
  Future<Result<RoleSelectionEntity, Failure>> getRoleSelection() async {
    try {
      final response = await remoteDataSource.getRoleSelection();
      return Success(response.toEntity());
    } catch (error) {
      return Error(FailureExceptions.getException(error));
    }
  }
}
