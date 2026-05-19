
import 'package:feedu/core/common/entities/active_student_entity.dart';
import 'package:feedu/core/common/models/active_student_model.dart';
import 'package:injectable/injectable.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/network_exceptions.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/post_grade_first_screen/data/datasources/post_grade_first_screen_remote_data_source.dart';
import 'package:feedu/features/post_grade_first_screen/domain/repositories/post_grade_first_screen_repository_domain.dart';

@LazySingleton(as: PostGradeFirstScreenRepositoryDomain)
class PostGradeFirstScreenRepositoryData implements PostGradeFirstScreenRepositoryDomain{
  final BasePostGradeFirstScreenRemoteDataSource remoteDataSource;


  PostGradeFirstScreenRepositoryData(this.remoteDataSource);

@override
  Future<Result<List<ActiveStudentEntity>, Failure>> getEnrolledStudents() async {
    try {
      final response = await remoteDataSource.getEnrolledStudents();
      return Success(response.map((model)=>model.toEntity()).toList());
    } catch (error) {
      return Error(FailureExceptions.getException(error));
    }
  }
}
