import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'student_settings_di.config.dart'; 

@InjectableInit(
  initializerName: 'initStudentSettings',
   // Optional: specify the directory to scan for injectable annotations
  generateForDir: ['lib/features/student_settings'],
)
void configureStudentSettings(GetIt getIt) {
  getIt.initStudentSettings();
}
