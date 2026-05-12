import 'package:get_it/get_it.dart';
import 'package:feedu/core/di/configure_dependencies.config.dart';
import 'package:injectable/injectable.dart';
import 'package:feedu/features/instructor_home/di/instructor_home_di.dart';
import 'package:feedu/features/instructor_navigation_screen/di/instructor_navigation_screen_di.dart';
import 'package:feedu/features/instructor_dashboard/di/instructor_dashboard_di.dart';
import 'package:feedu/features/instructor_notifications/di/instructor_notifications_di.dart';
import 'package:feedu/features/instructor_settings/di/instructor_settings_di.dart';
import 'package:feedu/features/post_task_screen/di/post_task_screen_di.dart';
import 'package:feedu/features/post_grade_first_screen/di/post_grade_first_screen_di.dart';
import 'package:feedu/features/post_grade_second_screen/di/post_grade_second_screen_di.dart';
import 'package:feedu/features/post_grade_third_screen/di/post_grade_third_screen_di.dart';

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
    configurePostTaskScreen(getIt);
    configurePostGradeFirstScreen(getIt);
    configurePostGradeSecondScreen(getIt);
    configurePostGradeThirdScreen(getIt);
}
