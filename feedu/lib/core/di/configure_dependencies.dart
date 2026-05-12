import 'package:feedu/features/role_selection/di/role_selection_di.dart';
import 'package:get_it/get_it.dart';
import 'package:feedu/core/di/configure_dependencies.config.dart';
import 'package:injectable/injectable.dart';
import 'package:feedu/features/sign_in/di/sign_in_di.dart';
import 'package:feedu/features/sign_up/di/sign_up_di.dart';
import 'package:feedu/features/forgetpassword/di/forgetpassword_di.dart';
import 'package:feedu/features/dashboard_instructor/di/dashboard_instructor_di.dart';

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
}
