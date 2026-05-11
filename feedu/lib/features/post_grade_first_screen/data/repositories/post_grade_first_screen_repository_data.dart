
import 'package:injectable/injectable.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/network_exceptions.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/post_grade_first_screen/domain/entities/post_grade_first_screen_entity.dart';

import 'package:feedu/features/post_grade_first_screen/data/datasources/post_grade_first_screen_remote_data_source.dart';
import 'package:feedu/features/post_grade_first_screen/data/models/post_grade_first_screen_model.dart';
import 'package:feedu/features/post_grade_first_screen/domain/repositories/post_grade_first_screen_repository_domain.dart';

@LazySingleton(as: PostGradeFirstScreenRepositoryDomain)
class PostGradeFirstScreenRepositoryData implements PostGradeFirstScreenRepositoryDomain{
  final BasePostGradeFirstScreenRemoteDataSource remoteDataSource;


  PostGradeFirstScreenRepositoryData(this.remoteDataSource);

@override
  Future<Result<PostGradeFirstScreenEntity, Failure>> getPostGradeFirstScreen() async {
    try {
      final response = await remoteDataSource.getPostGradeFirstScreen();
      return Success(response.toEntity());
    } catch (error) {
      return Error(FailureExceptions.getException(error));
    }
  }
}
