import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'student_home_di.config.dart'; 

@InjectableInit(
  initializerName: 'initStudentHome',
   // Optional: specify the directory to scan for injectable annotations
  generateForDir: ['lib/features/student_home'],
)
void configureStudentHome(GetIt getIt) {
  getIt.initStudentHome();
}
