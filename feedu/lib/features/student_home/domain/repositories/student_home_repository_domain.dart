import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/student_home/domain/entities/student_home_entity.dart';

abstract class StudentHomeRepositoryDomain {
    Future<Result<StudentHomeEntity, Failure>> getStudentHome();
}
