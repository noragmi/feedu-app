import 'package:feedu/features/role_selection/presentation/cubit/role_selection_cubit.dart';
import 'package:feedu/features/role_selection/presentation/pages/role_selection_feature_screen.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter/material.dart';
import 'routers.dart';
import 'package:get_it/get_it.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:feedu/features/sign_in/presentation/pages/sign_in_feature_screen.dart';
import 'package:feedu/features/sign_in/presentation/cubit/sign_in_cubit.dart';
import 'package:feedu/features/sign_up/presentation/pages/sign_up_feature_screen.dart';
import 'package:feedu/features/sign_up/presentation/cubit/sign_up_cubit.dart';
import 'package:feedu/features/forgetpassword/presentation/pages/forgetpassword_feature_screen.dart';
import 'package:feedu/features/forgetpassword/presentation/cubit/forgetpassword_cubit.dart';
import 'package:feedu/features/dashboard_instructor/presentation/pages/dashboard_instructor_feature_screen.dart';
import 'package:feedu/features/dashboard_instructor/presentation/cubit/dashboard_instructor_cubit.dart';
import 'package:feedu/features/instructor_home/presentation/pages/instructor_home_feature_screen.dart';
import 'package:feedu/features/instructor_home/presentation/cubit/instructor_home_cubit.dart';
import 'package:feedu/features/instructor_navigation_screen/presentation/pages/instructor_navigation_screen_feature_screen.dart';
import 'package:feedu/features/instructor_navigation_screen/presentation/cubit/instructor_navigation_screen_cubit.dart';
import 'package:feedu/features/instructor_dashboard/presentation/pages/instructor_dashboard_feature_screen.dart';
import 'package:feedu/features/instructor_dashboard/presentation/cubit/instructor_dashboard_cubit.dart';
import 'package:feedu/features/instructor_notifications/presentation/pages/instructor_notifications_feature_screen.dart';
import 'package:feedu/features/instructor_notifications/presentation/cubit/instructor_notifications_cubit.dart';
import 'package:feedu/features/instructor_settings/presentation/pages/instructor_settings_feature_screen.dart';
import 'package:feedu/features/instructor_settings/presentation/cubit/instructor_settings_cubit.dart';
import 'package:feedu/features/instructor_dashboard_main_screen/presentation/pages/instructor_dashboard_main_screen_feature_screen.dart';
import 'package:feedu/features/instructor_dashboard_main_screen/presentation/cubit/instructor_dashboard_main_screen_cubit.dart';








class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: Routes.navigationScreen,
    routes: [
      GoRoute(
        path: Routes.splash,
        builder: (context, state) {
          return Scaffold(body: Center(child: Text("splash screen")));
        }, // SplashScreen
      ),
    
  GoRoute(
    path: Routes.signIn,
    builder: (context, state) => BlocProvider(
          create: (context) => SignInCubit(GetIt.I.get()),
          child: const SignInFeatureScreen(),
        ),
  ),

  GoRoute(
    path: Routes.signUp,
    builder: (context, state) => BlocProvider(
          create: (context) => SignUpCubit(GetIt.I.get()),
          child: const SignUpFeatureScreen(),
        ),
  ),

  GoRoute(
    path: Routes.roleSelection,
    builder: (context, state) => BlocProvider(
          create: (context) => RoleSelectionCubit(GetIt.I.get()),
          child: const RoleSelectionFeatureScreen(),
        ),
  ),

  GoRoute(
    path: Routes.forgetpassword,
    builder: (context, state) => BlocProvider(
          create: (context) => ForgetpasswordCubit(GetIt.I.get()),
          child: const ForgetpasswordFeatureScreen(),
        ),
  ),

  GoRoute(
    path: Routes.dashboardInstructor,
    builder: (context, state) {  
      final String studentName =state.extra as String;
      
      return BlocProvider(
          create: (context) => DashboardInstructorCubit(GetIt.I.get()),
          child:  DashboardInstructorFeatureScreen(studentName:studentName),
        );}
  ),


      GoRoute(
        path: Routes.instructorHome,
        builder: (context, state) => BlocProvider(
          create: (context) => InstructorHomeCubit(GetIt.I.get()),
          child: const InstructorHomeFeatureScreen(),
        ),
      ),

      GoRoute(
        path: Routes.navigationScreen,
        builder: (context, state) => BlocProvider(
          create: (context) => InstructorNavigationScreenCubit(GetIt.I.get()),
          child: const InstructorNavigationScreenFeatureScreen(),
        ),
      ),

      GoRoute(
        path: Routes.instructorDashboard,
        builder: (context, state) => BlocProvider(
          create: (context) => InstructorDashboardCubit(GetIt.I.get()),
          child: const InstructorDashboardFeatureScreen(),
        ),
      ),

      GoRoute(
        path: Routes.instructorNotifications,
        builder: (context, state) => BlocProvider(
          create: (context) => InstructorNotificationsCubit(GetIt.I.get()),
          child: const InstructorNotificationsFeatureScreen(),
        ),
      ),

      GoRoute(
        path: Routes.instructorSettings,
        builder: (context, state) => BlocProvider(
          create: (context) => InstructorSettingsCubit(GetIt.I.get()),
          child: const InstructorSettingsFeatureScreen(),
        ),
      ),
    
 

  GoRoute(
    path: Routes.instructorDashboardMainScreen,
    builder: (context, state) => BlocProvider(
          create: (context) => InstructorDashboardMainScreenCubit(GetIt.I.get()),
          child: const InstructorDashboardMainScreenFeatureScreen(),
        ),
  ),
],

    errorBuilder: (context, state) =>
        Scaffold(body: Center(child: Text('Page not found: ${state.uri}'))),
  );
}
