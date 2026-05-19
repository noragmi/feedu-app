import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/manage_class_room/sub/create_classroom/domain/entities/create_classroom_entity.dart';

abstract class CreateClassroomRepositoryDomain {
  Future<Result<void, Failure>> createClassroom(CreateClassroomEntity entity);
}
