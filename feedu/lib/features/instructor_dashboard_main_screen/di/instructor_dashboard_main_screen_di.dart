import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'instructor_dashboard_main_screen_di.config.dart'; 

@InjectableInit(
  initializerName: 'initInstructorDashboardMainScreen',
   // Optional: specify the directory to scan for injectable annotations
  generateForDir: ['lib/features/instructor_dashboard_main_screen'],
)
void configureInstructorDashboardMainScreen(GetIt getIt) {
  getIt.initInstructorDashboardMainScreen();
}
