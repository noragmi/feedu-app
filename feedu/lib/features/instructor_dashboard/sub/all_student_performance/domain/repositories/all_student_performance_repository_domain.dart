import 'package:multiple_result/multiple_result.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/instructor_dashboard/sub/all_student_performance/domain/entities/all_student_performance_entity.dart';

abstract class AllStudentPerformanceRepositoryDomain {
    Future<Result<AllStudentPerformanceEntity, Failure>> getAllStudentPerformance();
}
