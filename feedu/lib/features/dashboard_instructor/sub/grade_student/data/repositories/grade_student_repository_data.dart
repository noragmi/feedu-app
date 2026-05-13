
import 'package:injectable/injectable.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/network_exceptions.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/dashboard_instructor/sub/grade_student/domain/entities/grade_student_entity.dart';

import 'package:feedu/features/dashboard_instructor/sub/grade_student/data/datasources/grade_student_remote_data_source.dart';
import 'package:feedu/features/dashboard_instructor/sub/grade_student/data/models/grade_student_model.dart';
import 'package:feedu/features/dashboard_instructor/sub/grade_student/domain/repositories/grade_student_repository_domain.dart';

@LazySingleton(as: GradeStudentRepositoryDomain)
class GradeStudentRepositoryData implements GradeStudentRepositoryDomain{
  final BaseGradeStudentRemoteDataSource remoteDataSource;


  GradeStudentRepositoryData(this.remoteDataSource);

@override
  Future<Result<GradeStudentEntity, Failure>> getGradeStudent() async {
    try {
      final response = await remoteDataSource.getGradeStudent();
      return Success(response.toEntity());
    } catch (error) {
      return Error(FailureExceptions.getException(error));
    }
  }
}
