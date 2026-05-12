
import 'package:injectable/injectable.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/network_exceptions.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/instructor_home/sub/post_grade/domain/entities/post_grade_entity.dart';

import 'package:feedu/features/instructor_home/sub/post_grade/data/datasources/post_grade_remote_data_source.dart';
import 'package:feedu/features/instructor_home/sub/post_grade/data/models/post_grade_model.dart';
import 'package:feedu/features/instructor_home/sub/post_grade/domain/repositories/post_grade_repository_domain.dart';

@LazySingleton(as: PostGradeRepositoryDomain)
class PostGradeRepositoryData implements PostGradeRepositoryDomain{
  final BasePostGradeRemoteDataSource remoteDataSource;


  PostGradeRepositoryData(this.remoteDataSource);

@override
  Future<Result<PostGradeEntity, Failure>> getPostGrade() async {
    try {
      final response = await remoteDataSource.getPostGrade();
      return Success(response.toEntity());
    } catch (error) {
      return Error(FailureExceptions.getException(error));
    }
  }
}
