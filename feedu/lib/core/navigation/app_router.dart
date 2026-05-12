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
import 'package:feedu/features/post_task_screen/presentation/pages/post_task_screen_feature_screen.dart';
import 'package:feedu/features/post_task_screen/presentation/cubit/post_task_screen_cubit.dart';
import 'package:feedu/features/post_grade_first_screen/presentation/pages/post_grade_first_screen_feature_screen.dart';
import 'package:feedu/features/post_grade_first_screen/presentation/cubit/post_grade_first_screen_cubit.dart';
import 'package:feedu/features/post_grade_second_screen/presentation/pages/post_grade_second_screen_feature_screen.dart';
import 'package:feedu/features/post_grade_second_screen/presentation/cubit/post_grade_second_screen_cubit.dart';
import 'package:feedu/features/post_grade_third_screen/presentation/pages/post_grade_third_screen_feature_screen.dart';
import 'package:feedu/features/post_grade_third_screen/presentation/cubit/post_grade_third_screen_cubit.dart';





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
    path: Routes.postTaskScreen,
    builder: (context, state) => BlocProvider(
          create: (context) => PostTaskScreenCubit(GetIt.I.get()),
          child: const PostTaskScreenFeatureScreen(),
        ),
  ),

  GoRoute(
    path: Routes.postGradeFirstScreen,
    builder: (context, state) => BlocProvider(
          create: (context) => PostGradeFirstScreenCubit(GetIt.I.get()),
          child: const PostGradeFirstScreenFeatureScreen(),
        ),
  ),

  GoRoute(
    path: Routes.postGradeSecondScreen,
    builder: (context, state) => BlocProvider(
          create: (context) => PostGradeSecondScreenCubit(GetIt.I.get()),
          child: const PostGradeSecondScreenFeatureScreen(),
        ),
  ),

  GoRoute(
    path: Routes.postGradeThirdScreen,
    builder: (context, state) => BlocProvider(
          create: (context) => PostGradeThirdScreenCubit(GetIt.I.get()),
          child: const PostGradeThirdScreenFeatureScreen(),
        ),
  ),
],

    errorBuilder: (context, state) =>
        Scaffold(body: Center(child: Text('Page not found: ${state.uri}'))),
  );
}
