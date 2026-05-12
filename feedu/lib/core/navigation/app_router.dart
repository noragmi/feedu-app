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






class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: Routes.signIn,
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
    builder: (context, state) => BlocProvider(
          create: (context) => DashboardInstructorCubit(GetIt.I.get()),
          child: const DashboardInstructorFeatureScreen(),
        ),
  ),
],

    errorBuilder: (context, state) =>
        Scaffold(body: Center(child: Text('Page not found: ${state.uri}'))),
  );
}
