import 'package:multiple_result/multiple_result.dart';
import 'package:injectable/injectable.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/instructor_dashboard_main_screen/sub/top_less_student/domain/entities/top_less_student_entity.dart';
import 'package:feedu/features/instructor_dashboard_main_screen/sub/top_less_student/domain/repositories/top_less_student_repository_domain.dart';


@lazySingleton
class TopLessStudentUseCase {
  final TopLessStudentRepositoryDomain _repository;

  TopLessStudentUseCase(this._repository);

  Future<Result<List<TopLessStudentEntity>, Failure>> getTopStudent({
    required String bootcampId,
  }) {
    return _repository.getTopStudent(bootcampId: bootcampId);
  }

  Future<Result<List<TopLessStudentEntity>, Failure>> getLessStudent({
    required String bootcampId,
  }) {
    return _repository.getLessStudent(bootcampId: bootcampId);
  }
}

/*
@lazySingleton
class TopLessStudentUseCase {
  final TopLessStudentRepositoryDomain _repositoryData;

  TopLessStudentUseCase(this._repositoryData);

   Future<Result<TopLessStudentEntity, Failure>> getTopLessStudent() async {
    return _repositoryData.getTopLessStudent();
  }
}
*/