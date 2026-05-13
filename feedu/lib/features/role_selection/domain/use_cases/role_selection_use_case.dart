import 'package:feedu/features/role_selection/domain/entities/role_selection_entity.dart';
import 'package:feedu/features/role_selection/domain/repositories/role_selection_repository_domain.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:injectable/injectable.dart';
import 'package:feedu/core/errors/failure.dart';


@lazySingleton
class RoleSelectionUseCase {
  final RoleSelectionRepositoryDomain _repositoryData;

  RoleSelectionUseCase(this._repositoryData);

   Future<Result<RoleSelectionEntity, Failure>> getRoleSelection() async {
    return _repositoryData.getRoleSelection();
  }
}
