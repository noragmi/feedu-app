import 'package:get_it/get_it.dart';
import 'package:feedu/core/di/configure_dependencies.config.dart';
import 'package:injectable/injectable.dart';
import 'package:feedu/features/instructor_home/di/instructor_home_di.dart';
import 'package:feedu/features/instructor_navigation_screen/di/instructor_navigation_screen_di.dart';
import 'package:feedu/features/instructor_dashboard/di/instructor_dashboard_di.dart';
import 'package:feedu/features/instructor_notifications/di/instructor_notifications_di.dart';
import 'package:feedu/features/instructor_settings/di/instructor_settings_di.dart';
import 'package:feedu/features/student_settings/di/student_settings_di.dart';
import 'package:feedu/features/student_dashboard/di/student_dashboard_di.dart';
import 'package:feedu/features/student_home/di/student_home_di.dart';

@InjectableInit(
  initializerName: 'init', 
  preferRelativeImports: true,
  asExtension: true, 
  generateForDir: ['lib/core'],
)

Future<void> configureDependencies() async {
  final getIt = GetIt.instance;
  getIt.init();
    configureInstructorHome(getIt);
    configureNavigationScreen(getIt);
    configureInstructorDashboard(getIt);
    configureInstructorNotifications(getIt);
    configureInstructorSettings(getIt);
    configureStudentSettings(getIt);
    configureStudentDashboard(getIt);
    configureStudentHome(getIt);
}
