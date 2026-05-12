import 'package:multiple_result/multiple_result.dart';
import 'package:injectable/injectable.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/student_home/domain/entities/student_home_entity.dart';
import 'package:feedu/features/student_home/domain/repositories/student_home_repository_domain.dart';


@lazySingleton
class StudentHomeUseCase {
  final StudentHomeRepositoryDomain _repositoryData;

  StudentHomeUseCase(this._repositoryData);

   Future<Result<StudentHomeEntity, Failure>> getStudentHome() async {
    return _repositoryData.getStudentHome();
  }
}
