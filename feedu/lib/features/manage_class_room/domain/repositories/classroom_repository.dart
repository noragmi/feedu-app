import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/manage_class_room/domain/entities/classroom_entity.dart';

abstract class ClassroomRepository {
  Future<Result<List<ClassroomEntity>, Failure>> getClassrooms();
  Future<Result<void, Failure>> deleteClassroom(String id);
  Future<Result<void, Failure>> updateClassroom(ClassroomEntity entity);
}
