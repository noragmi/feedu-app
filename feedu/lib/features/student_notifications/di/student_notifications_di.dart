import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'student_notifications_di.config.dart'; 

@InjectableInit(
  initializerName: 'initStudentNotifications',
   // Optional: specify the directory to scan for injectable annotations
  generateForDir: ['lib/features/student_notifications'],
)
void configureStudentNotifications(GetIt getIt) {
  getIt.initStudentNotifications();
}
