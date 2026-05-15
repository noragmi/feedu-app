import 'package:multiple_result/multiple_result.dart';
import 'package:injectable/injectable.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/manage_class_room/domain/entities/classroom_entity.dart';
import 'package:feedu/features/manage_class_room/domain/repositories/classroom_repository.dart';

@lazySingleton
class ClassroomUseCase {
  final ClassroomRepository _repository;

  ClassroomUseCase(this._repository);

  Future<Result<List<ClassroomEntity>, Failure>> getClassrooms() {
    return _repository.getClassrooms();
  }

  Future<Result<void, Failure>> deleteClassroom(String id) {
    return _repository.deleteClassroom(id);
  }

  Future<Result<void, Failure>> updateClassroom(ClassroomEntity entity) {
    return _repository.updateClassroom(entity);
  }
}
