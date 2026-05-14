import 'package:multiple_result/multiple_result.dart';
import 'package:injectable/injectable.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/manage_class_room/sub/create_classroom/domain/entities/create_classroom_entity.dart';
import 'package:feedu/features/manage_class_room/sub/create_classroom/domain/repositories/create_classroom_repository_domain.dart';


@lazySingleton
class CreateClassroomUseCase {
  final CreateClassroomRepositoryDomain _repositoryData;

  CreateClassroomUseCase(this._repositoryData);

   Future<Result<CreateClassroomEntity, Failure>> getCreateClassroom() async {
    return _repositoryData.getCreateClassroom();
  }
}
