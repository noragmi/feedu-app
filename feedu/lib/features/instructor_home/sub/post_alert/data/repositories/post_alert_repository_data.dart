
import 'package:injectable/injectable.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/network_exceptions.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/instructor_home/sub/post_alert/domain/entities/post_alert_entity.dart';

import 'package:feedu/features/instructor_home/sub/post_alert/data/datasources/post_alert_remote_data_source.dart';
import 'package:feedu/features/instructor_home/sub/post_alert/data/models/post_alert_model.dart';
import 'package:feedu/features/instructor_home/sub/post_alert/domain/repositories/post_alert_repository_domain.dart';

@LazySingleton(as: PostAlertRepositoryDomain)
class PostAlertRepositoryData implements PostAlertRepositoryDomain{
  final BasePostAlertRemoteDataSource remoteDataSource;


  PostAlertRepositoryData(this.remoteDataSource);

@override
  Future<Result<PostAlertEntity, Failure>> getPostAlert() async {
    try {
      final response = await remoteDataSource.getPostAlert();
      return Success(response.toEntity());
    } catch (error) {
      return Error(FailureExceptions.getException(error));
    }
  }
}
