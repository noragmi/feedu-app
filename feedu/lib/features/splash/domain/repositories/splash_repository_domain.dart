import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/splash/domain/entities/splash_entity.dart';

abstract class SplashRepositoryDomain {
    Future<Result<SplashEntity, Failure>> checkStatus();
}
