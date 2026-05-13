import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/role_selection/domain/entities/role_selection_entity.dart';

abstract class RoleSelectionRepositoryDomain {
    Future<Result<RoleSelectionEntity, Failure>> getRoleSelection();
}
