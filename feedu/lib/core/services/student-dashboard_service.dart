import 'package:feedu/core/common/entities/student_dashboard_entity.dart';
import 'package:injectable/injectable.dart';
@lazySingleton
class StudentDashboardService {

  List<StudentDashboardInstructorEntity> _students = [];
  List<StudentDashboardInstructorEntity> get students => _students;

  void setStudents(List<StudentDashboardInstructorEntity> students) {
    _students = students;
  }

  bool get hasData => _students.isNotEmpty;
}