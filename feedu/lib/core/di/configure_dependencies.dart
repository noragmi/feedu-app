import 'package:feedu/features/role_selection/di/role_selection_di.dart';
import 'package:get_it/get_it.dart';
import 'package:feedu/core/di/configure_dependencies.config.dart';
import 'package:injectable/injectable.dart';
import 'package:feedu/features/sign_in/di/sign_in_di.dart';
import 'package:feedu/features/sign_up/di/sign_up_di.dart';
import 'package:feedu/features/forgetpassword/di/forgetpassword_di.dart';
import 'package:feedu/features/dashboard_instructor/di/dashboard_instructor_di.dart';
import 'package:feedu/features/instructor_home/di/instructor_home_di.dart';
import 'package:feedu/features/instructor_navigation_screen/di/instructor_navigation_screen_di.dart';
import 'package:feedu/features/instructor_dashboard/di/instructor_dashboard_di.dart';
import 'package:feedu/features/instructor_notifications/di/instructor_notifications_di.dart';
import 'package:feedu/features/instructor_settings/di/instructor_settings_di.dart';
import 'package:feedu/features/sub/qr_code_generator/di/qr_code_generator_di.dart';
import 'package:feedu/features/sub/request_message/di/request_message_di.dart';
import 'package:feedu/features/sub/scanner_camera/di/scanner_camera_di.dart';
import 'package:feedu/features/instructor_dashboard_main_screen/di/instructor_dashboard_main_screen_di.dart';
import 'package:feedu/features/sub/cardinfodashboard/di/cardinfodashboard_di.dart';

@InjectableInit(
  initializerName: 'init', 
  preferRelativeImports: true,
  asExtension: true, 
  generateForDir: ['lib/core'],
)

Future<void> configureDependencies() async {
  final getIt = GetIt.instance;
  getIt.init();
    configureSignIn(getIt);
    configureSignUp(getIt);
    configureRoleSelection(getIt);
    configureForgetpassword(getIt);
    configureDashboardInstructor(getIt);
    configureInstructorHome(getIt);
    configureNavigationScreen(getIt);
    configureInstructorDashboard(getIt);
    configureInstructorNotifications(getIt);
    configureInstructorSettings(getIt);
    configureQrCodeGeneratorSub(getIt);
    configureRequestMessageSub(getIt);
    configureScannerCameraSub(getIt);
    configureInstructorDashboardMainScreen(getIt);
    configureCardinfodashboardSub(getIt);
}
