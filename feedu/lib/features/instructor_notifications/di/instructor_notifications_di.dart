import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'instructor_notifications_di.config.dart'; 

@InjectableInit(
  initializerName: 'initInstructorNotifications',
   // Optional: specify the directory to scan for injectable annotations
  generateForDir: ['lib/features/instructor_notifications'],
)
void configureInstructorNotifications(GetIt getIt) {
  getIt.initInstructorNotifications();
}
