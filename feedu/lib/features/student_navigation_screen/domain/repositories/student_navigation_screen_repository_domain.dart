import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/student_navigation_screen/domain/entities/student_navigation_screen_entity.dart';

abstract class StudentNavigationScreenRepositoryDomain {
    Future<Result<StudentNavigationScreenEntity, Failure>> getStudentNavigationScreen();
}
