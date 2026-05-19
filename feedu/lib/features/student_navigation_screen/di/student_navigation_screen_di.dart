import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'student_navigation_screen_di.config.dart'; 

@InjectableInit(
  initializerName: 'initStudentNavigationScreen',
   // Optional: specify the directory to scan for injectable annotations
  generateForDir: ['lib/features/student_navigation_screen'],
)
void configureStudentNavigationScreen(GetIt getIt) {
  getIt.initStudentNavigationScreen();
}
