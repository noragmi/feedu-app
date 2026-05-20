import 'package:feedu/core/di/configure_dependencies.config.dart';
import 'package:feedu/features/post_grade_second_screen/di/post_grade_second_screen_di.dart';
import 'package:feedu/features/post_task_screen/di/post_task_screen_di.dart';
import 'package:feedu/features/role_selection/di/role_selection_di.dart';
import 'package:feedu/features/sub/scanner_camera/di/scanner_camera_di.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:feedu/features/sign_in/di/sign_in_di.dart';
import 'package:feedu/features/sign_up/di/sign_up_di.dart';
import 'package:feedu/features/dashboard_instructor/di/dashboard_instructor_di.dart';
import 'package:feedu/features/instructor_home/di/instructor_home_di.dart';
import 'package:feedu/features/instructor_navigation_screen/di/instructor_navigation_screen_di.dart';
import 'package:feedu/features/instructor_dashboard/di/instructor_dashboard_di.dart';
import 'package:feedu/features/instructor_notifications/di/instructor_notifications_di.dart';
import 'package:feedu/features/instructor_settings/di/instructor_settings_di.dart';
import 'package:feedu/features/sub/qr_code_generator/di/qr_code_generator_di.dart';
import 'package:feedu/features/sub/request_message/di/request_message_di.dart';
import 'package:feedu/features/instructor_dashboard_main_screen/di/instructor_dashboard_main_screen_di.dart';
import 'package:feedu/features/sub/cardinfodashboard/di/cardinfodashboard_di.dart';
import 'package:feedu/features/post_grade_first_screen/di/post_grade_first_screen_di.dart';
import 'package:feedu/features/post_grade_third_screen/di/post_grade_third_screen_di.dart';
import 'package:feedu/features/forget_password/di/forget_password_di.dart';
import 'package:feedu/features/splash/di/splash_di.dart';
import 'package:feedu/features/student_settings/di/student_settings_di.dart';
import 'package:feedu/features/student_dashboard/di/student_dashboard_di.dart';
import 'package:feedu/features/student_home/di/student_home_di.dart';
import 'package:feedu/features/student_navigation_screen/di/student_navigation_screen_di.dart';
import 'package:feedu/features/student_notifications/di/student_notifications_di.dart';
import 'package:feedu/features/manage_class_room/di/manage_class_room_di.dart';
import 'package:feedu/features/all_tasks/di/all_tasks_di.dart';
import 'package:feedu/features/task_details/di/task_details_di.dart';


@InjectableInit(
  preferRelativeImports: true,
  asExtension: true, 
  generateForDir: ['lib/core'],
)

Future<void> configureDependencies() async {
  final getIt = GetIt.instance;
  getIt.init();

    configureNavigationScreen(getIt);
    configureInstructorDashboard(getIt);
    configureInstructorNotifications(getIt);
    configurePostGradeFirstScreen(getIt);
    configurePostGradeThirdScreen(getIt);
    configurePostGradeSecondScreen(getIt);
    configurePostTaskScreen(getIt);
    configureSignIn(getIt);
    configureSignUp(getIt);
    configureRoleSelection(getIt);
    configureForgetPassword(getIt);
    configureDashboardInstructor(getIt);
    configureInstructorHome(getIt);
    configureInstructorSettings(getIt);
    configureQrCodeGeneratorSub(getIt);
    configureRequestMessageSub(getIt);
   configureScannerCameraSub(getIt);
    configureInstructorDashboardMainScreen(getIt);
    configureCardinfodashboardSub(getIt);
    configureSplash(getIt);
    configureStudentSettings(getIt);
    configureStudentDashboard(getIt);
    configureStudentHome(getIt);
    configureStudentNavigationScreen(getIt);
    configureStudentNotifications(getIt);
    configureManageClassRoom(getIt);
    configureAllTasks(getIt);
    configureTaskDetails(getIt);
}
