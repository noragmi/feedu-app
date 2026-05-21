import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/dashboard_instructor/sub/performance/domain/entities/performance_entity.dart';
import 'package:feedu/features/dashboard_instructor/sub/performance/domain/repositories/performance_repository_domain.dart';
import 'package:injectable/injectable.dart';
import 'package:multiple_result/multiple_result.dart';

@lazySingleton
class PerformanceUseCase {
  final PerformanceRepositoryDomain _repository;

  PerformanceUseCase(this._repository);

  Future<Result<List<PerformanceEntity>, Failure>> getPerformance({
    required String bootcampId,
  }) {
    return _repository.getPerformance(bootcampId: bootcampId);
  }
}