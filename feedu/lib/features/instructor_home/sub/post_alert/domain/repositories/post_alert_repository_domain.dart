import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/instructor_home/sub/post_alert/domain/entities/post_alert_entity.dart';

abstract class PostAlertRepositoryDomain {
    Future<Result<PostAlertEntity, Failure>> getPostAlert();
}
