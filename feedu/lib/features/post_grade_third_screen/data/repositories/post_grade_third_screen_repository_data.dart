
import 'package:injectable/injectable.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/network_exceptions.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/post_grade_third_screen/domain/entities/post_grade_third_screen_entity.dart';

import 'package:feedu/features/post_grade_third_screen/data/datasources/post_grade_third_screen_remote_data_source.dart';
import 'package:feedu/features/post_grade_third_screen/data/models/post_grade_third_screen_model.dart';
import 'package:feedu/features/post_grade_third_screen/domain/repositories/post_grade_third_screen_repository_domain.dart';

@LazySingleton(as: PostGradeThirdScreenRepositoryDomain)
class PostGradeThirdScreenRepositoryData implements PostGradeThirdScreenRepositoryDomain{
  final BasePostGradeThirdScreenRemoteDataSource remoteDataSource;


  PostGradeThirdScreenRepositoryData(this.remoteDataSource);

@override
  Future<Result<PostGradeThirdScreenEntity, Failure>> getPostGradeThirdScreen() async {
    try {
      final response = await remoteDataSource.getPostGradeThirdScreen();
      return Success(response.toEntity());
    } catch (error) {
      return Error(FailureExceptions.getException(error));
    }
  }
}
