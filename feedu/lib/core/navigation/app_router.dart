import 'package:go_router/go_router.dart';
import 'package:flutter/material.dart';
import 'routers.dart';
import 'package:get_it/get_it.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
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
import 'package:feedu/features/student_settings/presentation/pages/student_settings_feature_screen.dart';
import 'package:feedu/features/student_settings/presentation/cubit/student_settings_cubit.dart';
import 'package:feedu/features/student_dashboard/presentation/pages/student_dashboard_feature_screen.dart';
import 'package:feedu/features/student_dashboard/presentation/cubit/student_dashboard_cubit.dart';
import 'package:feedu/features/student_home/presentation/pages/student_home_feature_screen.dart';
import 'package:feedu/features/student_home/presentation/cubit/student_home_cubit.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: Routes.studentDashboard,
    routes: [
      GoRoute(
        path: Routes.splash,
        builder: (context, state) {
          return Scaffold(body: Center(child: Text("splash screen")));
        }, // SplashScreen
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
        path: Routes.studentSettings,
        builder: (context, state) => BlocProvider(
          create: (context) => StudentSettingsCubit(GetIt.I.get()),
          child: const StudentSettingsFeatureScreen(),
        ),
      ),

      GoRoute(
        path: Routes.studentDashboard,
        builder: (context, state) => BlocProvider(
          create: (context) => StudentDashboardCubit(GetIt.I.get()),
          child: const StudentDashboardFeatureScreen(),)),

         GoRoute(  
        path: Routes.studentHome,
        builder: (context, state) => BlocProvider(
          create: (context) => StudentHomeCubit(GetIt.I.get()),
          child: const StudentHomeFeatureScreen(),
        ),
      ),
    ],

    errorBuilder: (context, state) =>
        Scaffold(body: Center(child: Text('Page not found: ${state.uri}'))),
  );
}
