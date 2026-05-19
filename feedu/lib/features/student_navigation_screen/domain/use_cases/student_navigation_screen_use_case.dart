import 'package:multiple_result/multiple_result.dart';
import 'package:injectable/injectable.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/student_navigation_screen/domain/entities/student_navigation_screen_entity.dart';
import 'package:feedu/features/student_navigation_screen/domain/repositories/student_navigation_screen_repository_domain.dart';


@lazySingleton
class StudentNavigationScreenUseCase {
  final StudentNavigationScreenRepositoryDomain _repositoryData;

  StudentNavigationScreenUseCase(this._repositoryData);

   Future<Result<StudentNavigationScreenEntity, Failure>> getStudentNavigationScreen() async {
    return _repositoryData.getStudentNavigationScreen();
  }
}
