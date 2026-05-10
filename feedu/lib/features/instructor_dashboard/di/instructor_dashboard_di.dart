import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'instructor_dashboard_di.config.dart'; 

@InjectableInit(
  initializerName: 'initInstructorDashboard',
   // Optional: specify the directory to scan for injectable annotations
  generateForDir: ['lib/features/instructor_dashboard'],
)
void configureInstructorDashboard(GetIt getIt) {
  getIt.initInstructorDashboard();
}
