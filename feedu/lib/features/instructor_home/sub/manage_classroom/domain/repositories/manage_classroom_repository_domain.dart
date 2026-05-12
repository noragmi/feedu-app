import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/instructor_home/sub/manage_classroom/domain/entities/manage_classroom_entity.dart';

abstract class ManageClassroomRepositoryDomain {
    Future<Result<ManageClassroomEntity, Failure>> getManageClassroom();
}
