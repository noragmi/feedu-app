import 'package:multiple_result/multiple_result.dart';
import 'package:injectable/injectable.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/instructor_home/sub/manage_classroom/domain/entities/manage_classroom_entity.dart';
import 'package:feedu/features/instructor_home/sub/manage_classroom/domain/repositories/manage_classroom_repository_domain.dart';


@lazySingleton
class ManageClassroomUseCase {
  final ManageClassroomRepositoryDomain _repositoryData;

  ManageClassroomUseCase(this._repositoryData);

   Future<Result<ManageClassroomEntity, Failure>> getManageClassroom() async {
    return _repositoryData.getManageClassroom();
  }
}
