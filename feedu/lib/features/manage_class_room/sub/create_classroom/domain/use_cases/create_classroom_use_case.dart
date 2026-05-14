import 'package:multiple_result/multiple_result.dart';
import 'package:injectable/injectable.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/manage_class_room/sub/create_classroom/domain/entities/create_classroom_entity.dart';
import 'package:feedu/features/manage_class_room/sub/create_classroom/domain/repositories/create_classroom_repository_domain.dart';

@lazySingleton
class CreateClassroomUseCase {
  final CreateClassroomRepositoryDomain _repository;

  CreateClassroomUseCase(this._repository);

  Future<Result<void, Failure>> createClassroom(CreateClassroomEntity entity) {
    return _repository.createClassroom(entity);
  }
}
