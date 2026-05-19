import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'student_dashboard_di.config.dart'; 

@InjectableInit(
  initializerName: 'initStudentDashboard',
   // Optional: specify the directory to scan for injectable annotations
  generateForDir: ['lib/features/student_dashboard'],
)
void configureStudentDashboard(GetIt getIt) {
  getIt.initStudentDashboard();
}
