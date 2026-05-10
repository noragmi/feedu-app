import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'instructor_settings_di.config.dart'; 

@InjectableInit(
  initializerName: 'initInstructorSettings',
   // Optional: specify the directory to scan for injectable annotations
  generateForDir: ['lib/features/instructor_settings'],
)
void configureInstructorSettings(GetIt getIt) {
  getIt.initInstructorSettings();
}
