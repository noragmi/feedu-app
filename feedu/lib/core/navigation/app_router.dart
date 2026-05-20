import 'package:feedu/core/common/entities/active_student_entity.dart';
import 'package:feedu/core/common/entities/submission_entity.dart';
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

import 'package:feedu/features/post_task_screen/presentation/pages/post_task_screen_feature_screen.dart';
import 'package:feedu/features/post_task_screen/presentation/cubit/post_task_screen_cubit.dart';
import 'package:feedu/features/post_grade_first_screen/presentation/pages/post_grade_first_screen_feature_screen.dart';
import 'package:feedu/features/post_grade_first_screen/presentation/cubit/post_grade_first_screen_cubit.dart';
import 'package:feedu/features/post_grade_second_screen/presentation/pages/post_grade_second_screen_feature_screen.dart';
import 'package:feedu/features/post_grade_second_screen/presentation/cubit/post_grade_second_screen_cubit.dart';
import 'package:feedu/features/post_grade_third_screen/presentation/pages/post_grade_third_screen_feature_screen.dart';
import 'package:feedu/features/post_grade_third_screen/presentation/cubit/post_grade_third_screen_cubit.dart';
import 'package:feedu/features/forget_password/presentation/pages/forgetpassword_feature_screen.dart';
import 'package:feedu/features/forget_password/presentation/cubit/forgetpassword_cubit.dart';
import 'package:feedu/features/splash/presentation/pages/splash_feature_screen.dart';
import 'package:feedu/features/splash/presentation/cubit/splash_cubit.dart';
import 'package:feedu/features/student_settings/presentation/pages/student_settings_feature_screen.dart';
import 'package:feedu/features/student_settings/presentation/cubit/student_settings_cubit.dart';
import 'package:feedu/features/student_dashboard/presentation/pages/student_dashboard_feature_screen.dart';
import 'package:feedu/features/student_dashboard/presentation/cubit/student_dashboard_cubit.dart';
import 'package:feedu/features/student_home/presentation/pages/student_home_feature_screen.dart';
import 'package:feedu/features/student_home/presentation/cubit/student_home_cubit.dart';
import 'package:feedu/features/student_navigation_screen/presentation/pages/student_navigation_screen_feature_screen.dart';
import 'package:feedu/features/student_navigation_screen/presentation/cubit/student_navigation_screen_cubit.dart';
import 'package:feedu/features/student_notifications/presentation/pages/student_notifications_feature_screen.dart';
import 'package:feedu/features/student_notifications/presentation/cubit/student_notifications_cubit.dart';
import 'package:feedu/features/manage_class_room/presentation/pages/manage_class_room_feature_screen.dart';
import 'package:feedu/features/manage_class_room/presentation/cubit/manage_class_room_cubit.dart';
import 'package:feedu/features/all_tasks/presentation/pages/all_tasks_feature_screen.dart';
import 'package:feedu/features/all_tasks/presentation/cubit/all_tasks_cubit.dart';
import 'package:feedu/features/task_details/presentation/pages/task_details_feature_screen.dart';
import 'package:feedu/features/task_details/presentation/cubit/task_details_cubit.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: Routes.splash,
    routes: [
      GoRoute(
        path: Routes.instructorHome,
        builder: (context, state) => BlocProvider(
          create: (context) => InstructorHomeCubit(GetIt.I.get()),
          child: const InstructorHomeFeatureScreen(),
        ),
      ),

      GoRoute(
        path: Routes.instructorNavigationScreen,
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
          create: (context) =>
              InstructorDashboardMainScreenCubit(GetIt.I.get()),
          child: const InstructorDashboardMainScreenFeatureScreen(),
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
        path: Routes.studentSettings,
        builder: (context, state) => BlocProvider(
          create: (context) => StudentSettingsCubit(GetIt.I.get()),
          child: const StudentSettingsFeatureScreen(),
        ),
      ),

      GoRoute(
        path: Routes.signIn,
        builder: (context, state) {
          final bool isStudent = state.extra as bool;
          return BlocProvider(
            create: (context) => SignInCubit(GetIt.I.get()),
            child: SignInFeatureScreen(isStudent: isStudent),
          );
        },
      ),

      GoRoute(
        path: Routes.postGradeFirstScreen,
        builder: (context, state) => BlocProvider(
          create: (context) => PostGradeFirstScreenCubit(GetIt.I.get()),
          child: const PostGradeFirstScreenFeatureScreen(),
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
        path: Routes.postGradeSecondScreen,
        builder: (context, state) {
          final student = state.extra as ActiveStudentEntity;
          return BlocProvider(
            create: (context) => PostGradeSecondScreenCubit(GetIt.I.get()),
            child: PostGradeSecondScreenFeatureScreen(student: student),
          );
        },
      ),
      GoRoute(
        path: Routes.roleSelection,
        builder: (context, state) => BlocProvider(
          create: (context) => RoleSelectionCubit(GetIt.I.get()),
          child: const RoleSelectionFeatureScreen(),
        ),
      ),

      GoRoute(
        path: Routes.postGradeThirdScreen,
        builder: (context, state) {
          final allExtra = state.extra as List<dynamic>;
          final student = allExtra[0] as ActiveStudentEntity;
          final submission = allExtra[1] as SubmissionEntity;
          return BlocProvider(
            create: (context) => PostGradeThirdScreenCubit(GetIt.I.get()),
            child: PostGradeThirdScreenFeatureScreen(
              student: student,
              submission: submission,
            ),
          );
        },
      ),
      GoRoute(
        path: Routes.forgetPassword,
        builder: (context, state) => BlocProvider(
          create: (context) => ForgetPasswordCubit(GetIt.I.get()),
          child: const ForgetPasswordFeatureScreen(),
        ),
      ),

      GoRoute(
        path: Routes.dashboardInstructor,
        builder: (context, state) => BlocProvider(
          create: (context) => DashboardInstructorCubit(GetIt.I.get()),
          child: const DashboardInstructorFeatureScreen(studentName: ''),
        ),
      ),

      GoRoute(
        path: Routes.splash,
        builder: (context, state) => BlocProvider(
          create: (context) => SplashCubit(GetIt.I.get()),
          child: const SplashFeatureScreen(),
        ),
      ),
      GoRoute(
        path: Routes.studentDashboard,
        builder: (context, state) => BlocProvider(
          create: (context) => StudentDashboardCubit(GetIt.I.get()),
          child: const StudentDashboardFeatureScreen(),
        ),
      ),
      GoRoute(
        path: Routes.studentHome,
        builder: (context, state) => BlocProvider(
          create: (context) => StudentHomeCubit(GetIt.I.get()),
          child: const StudentHomeFeatureScreen(),
        ),
      ),

      GoRoute(
        path: Routes.studentNavigationScreen,
        builder: (context, state) => BlocProvider(
          create: (context) => StudentNavigationScreenCubit(GetIt.I.get()),
          child: const StudentNavigationScreenFeatureScreen(),
        ),
      ),

      GoRoute(
        path: Routes.studentNotifications,
        builder: (context, state) => BlocProvider(
          create: (context) => StudentNotificationsCubit(GetIt.I.get()),
          child: const StudentNotificationsFeatureScreen(),
        ),
      ),

      GoRoute(
        path: Routes.manageClassRoom,
        builder: (context, state) => BlocProvider(
          create: (context) => ManageClassRoomCubit(GetIt.I.get()),
          child: const ManageClassRoomFeatureScreen(),
        ),
      ),
       GoRoute(
        path: Routes.allTasks,
        builder: (context, state) => BlocProvider(
          create: (context) => AllTasksCubit(GetIt.I.get()),
          child: const AllTasksFeatureScreen(),
        ),
      ),

      GoRoute(
        path: Routes.taskDetails,
        builder: (context, state) {
          final taskId = state.extra as String;
          return BlocProvider(
            create: (context) => TaskDetailsCubit(GetIt.I.get()),
            child: TaskDetailsFeatureScreen(taskId: taskId),
          );
        },
      ),
    ],

    errorBuilder: (context, state) =>
        Scaffold(body: Center(child: Text('Page not found: ${state.uri}'))),
  );
}
/*  initialLocation: Routes.navigationScreen,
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
 */