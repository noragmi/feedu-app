import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/instructor_dashboard_main_screen/sub/top_less_student/domain/entities/top_less_student_entity.dart';

abstract class TopLessStudentRepositoryDomain {
  Future<Result<List<TopLessStudentEntity>, Failure>> getTopStudent({
    required String bootcampId,
  });

  Future<Result<List<TopLessStudentEntity>, Failure>> getLessStudent({
    required String bootcampId,
  });
}
/*
abstract class TopLessStudentRepositoryDomain {
    Future<Result<TopLessStudentEntity, Failure>> getTopLessStudent();
      Future<Result<List<TopLessStudentEntity>, Failure>> getLessStudent({
    required String bootcampId,
    required bool isTop,
  });
  
  Future<Result<List<TopLessStudentEntity>, Failure>> getTopStudent({
    required String bootcampId,
    required bool isTop,
  });
}*/

