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
/*@lazySingleton
class UserService {
  UserModel? _user;

  set setUser(UserModel? user) => _user = user;
  UserModel? get getUser => _user;


  bool get isInstructor => _user?.role == 'instructor';
  bool get isStudent => _user?.role == 'student';
}*/


/*flutter pub run build_runner build


dart run build_runner build --delete-conflicting-outputs
 */