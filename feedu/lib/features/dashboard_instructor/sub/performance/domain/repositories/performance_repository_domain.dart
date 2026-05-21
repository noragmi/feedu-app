import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/dashboard_instructor/sub/performance/domain/entities/performance_entity.dart';

abstract class PerformanceRepositoryDomain {
  Future<Result<List<PerformanceEntity>, Failure>> getPerformance({
    required String bootcampId,
  });
}