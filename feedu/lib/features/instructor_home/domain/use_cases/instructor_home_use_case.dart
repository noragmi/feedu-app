import 'package:multiple_result/multiple_result.dart';
import 'package:injectable/injectable.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/instructor_home/domain/entities/instructor_home_entity.dart';
import 'package:feedu/features/instructor_home/domain/repositories/instructor_home_repository_domain.dart';


@lazySingleton
class InstructorHomeUseCase {
  final InstructorHomeRepositoryDomain _repositoryData;

  InstructorHomeUseCase(this._repositoryData);

   Future<Result<InstructorHomeEntity, Failure>> getInstructorHome() async {
    return _repositoryData.getInstructorHome();
  }
}
