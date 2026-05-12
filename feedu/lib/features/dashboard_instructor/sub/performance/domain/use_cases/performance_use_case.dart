import 'package:multiple_result/multiple_result.dart';
import 'package:injectable/injectable.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/dashboard_instructor/sub/performance/domain/entities/performance_entity.dart';
import 'package:feedu/features/dashboard_instructor/sub/performance/domain/repositories/performance_repository_domain.dart';


@lazySingleton
class PerformanceUseCase {
  final PerformanceRepositoryDomain _repositoryData;

  PerformanceUseCase(this._repositoryData);

   Future<Result<PerformanceEntity, Failure>> getPerformance() async {
    return _repositoryData.getPerformance();
  }
}
