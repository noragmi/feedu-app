
import 'package:injectable/injectable.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/network_exceptions.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/student_navigation_screen/domain/entities/student_navigation_screen_entity.dart';

import 'package:feedu/features/student_navigation_screen/data/datasources/student_navigation_screen_remote_data_source.dart';
import 'package:feedu/features/student_navigation_screen/data/models/student_navigation_screen_model.dart';
import 'package:feedu/features/student_navigation_screen/domain/repositories/student_navigation_screen_repository_domain.dart';

@LazySingleton(as: StudentNavigationScreenRepositoryDomain)
class StudentNavigationScreenRepositoryData implements StudentNavigationScreenRepositoryDomain{
  final BaseStudentNavigationScreenRemoteDataSource remoteDataSource;


  StudentNavigationScreenRepositoryData(this.remoteDataSource);

@override
  Future<Result<StudentNavigationScreenEntity, Failure>> getStudentNavigationScreen() async {
    try {
      final response = await remoteDataSource.getStudentNavigationScreen();
      return Success(response.toEntity());
    } catch (error) {
      return Error(FailureExceptions.getException(error));
    }
  }
}
