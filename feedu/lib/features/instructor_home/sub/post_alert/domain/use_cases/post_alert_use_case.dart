import 'package:multiple_result/multiple_result.dart';
import 'package:injectable/injectable.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/instructor_home/sub/post_alert/domain/entities/post_alert_entity.dart';
import 'package:feedu/features/instructor_home/sub/post_alert/domain/repositories/post_alert_repository_domain.dart';


@lazySingleton
class PostAlertUseCase {
  final PostAlertRepositoryDomain _repositoryData;

  PostAlertUseCase(this._repositoryData);

   Future<Result<PostAlertEntity, Failure>> getPostAlert() async {
    return _repositoryData.getPostAlert();
  }
}
