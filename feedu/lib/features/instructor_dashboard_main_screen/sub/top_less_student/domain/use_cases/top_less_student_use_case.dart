import 'package:feedu/core/common/entities/student_dashboard_entity.dart';
import 'package:multiple_result/multiple_result.dart';
import 'package:injectable/injectable.dart';
import 'package:feedu/core/errors/failure.dart';
import 'package:feedu/features/instructor_dashboard_main_screen/sub/top_less_student/domain/repositories/top_less_student_repository_domain.dart';

@lazySingleton
class TopLessStudentUseCase {
  final TopLessStudentRepositoryDomain _repository;

  TopLessStudentUseCase(this._repository);

  Future<Result<List<StudentDashboardInstructorEntity>, Failure>> getStudents({
    required String bootcampId,
  }) {
    return _repository.getStudents(bootcampId: bootcampId);
  }
}