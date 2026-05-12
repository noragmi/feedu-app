import 'package:multiple_result/multiple_result.dart';
import 'package:injectable/injectable.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/instructor_dashboard/sub/all_student_performance/domain/entities/all_student_performance_entity.dart';
import 'package:feedu/features/instructor_dashboard/sub/all_student_performance/domain/repositories/all_student_performance_repository_domain.dart';


@lazySingleton
class AllStudentPerformanceUseCase {
  final AllStudentPerformanceRepositoryDomain _repositoryData;

  AllStudentPerformanceUseCase(this._repositoryData);

   Future<Result<AllStudentPerformanceEntity, Failure>> getAllStudentPerformance() async {
    return _repositoryData.getAllStudentPerformance();
  }
}
