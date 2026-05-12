import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'instructor_home_di.config.dart'; 

@InjectableInit(
  initializerName: 'initInstructorHome',
   // Optional: specify the directory to scan for injectable annotations
  generateForDir: ['lib/features/instructor_home'],
)
void configureInstructorHome(GetIt getIt) {
  getIt.initInstructorHome();
}
