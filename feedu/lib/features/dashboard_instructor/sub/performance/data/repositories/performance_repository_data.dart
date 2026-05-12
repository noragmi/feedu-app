
import 'package:injectable/injectable.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/network_exceptions.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/dashboard_instructor/sub/performance/domain/entities/performance_entity.dart';

import 'package:feedu/features/dashboard_instructor/sub/performance/data/datasources/performance_remote_data_source.dart';
import 'package:feedu/features/dashboard_instructor/sub/performance/data/models/performance_model.dart';
import 'package:feedu/features/dashboard_instructor/sub/performance/domain/repositories/performance_repository_domain.dart';

@LazySingleton(as: PerformanceRepositoryDomain)
class PerformanceRepositoryData implements PerformanceRepositoryDomain{
  final BasePerformanceRemoteDataSource remoteDataSource;


  PerformanceRepositoryData(this.remoteDataSource);

@override
  Future<Result<PerformanceEntity, Failure>> getPerformance() async {
    try {
      final response = await remoteDataSource.getPerformance();
      return Success(response.toEntity());
    } catch (error) {
      return Error(FailureExceptions.getException(error));
    }
  }
}
