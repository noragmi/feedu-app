import 'package:injectable/injectable.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/network_exceptions.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/splash/domain/entities/splash_entity.dart';

import 'package:feedu/features/splash/data/datasources/splash_remote_data_source.dart';
import 'package:feedu/features/splash/domain/repositories/splash_repository_domain.dart';

@LazySingleton(as: SplashRepositoryDomain)
class SplashRepositoryData implements SplashRepositoryDomain {
  final BaseSplashRemoteDataSource _remoteDataSource;

  SplashRepositoryData(this._remoteDataSource);

  @override
  Future<Result<SplashEntity, Failure>> checkStatus() async {
    try {
      final model = await _remoteDataSource.checkStatus();
      return Success(model.toEntity());
    } on Failure catch (error) {
      return Error(error);
    } catch (error) {
      return Error(FailureExceptions.getException(error));
    }
  }
}
