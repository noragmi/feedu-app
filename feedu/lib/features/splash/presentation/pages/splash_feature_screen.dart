import 'package:any_image_view/any_image_view.dart';
import 'package:feedu/core/common/enums/role_enum.dart';
import 'package:feedu/core/extensions/context_extensions.dart';
import 'package:feedu/core/extensions/font_extensions.dart';
import 'package:feedu/core/navigation/routers.dart';
import 'package:feedu/core/widgets/loading_widget.dart';
import 'package:feedu/features/splash/presentation/cubit/splash_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:feedu/features/splash/presentation/cubit/splash_cubit.dart';
import 'package:go_router/go_router.dart';

class SplashFeatureScreen extends StatelessWidget {
  const SplashFeatureScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final _ = context.read<SplashCubit>();

    return Scaffold(
      body: BlocListener<SplashCubit, SplashState>(
        listener: (context, state) async {
          switch (state) {
            case SplashAuthenticatedState _:
              if (state.user.userRole?.toLowerCase() ==
                  Role.instructor.name.toLowerCase()) {
                await Future.delayed(Duration(milliseconds: 2000));
                if (context.mounted) {
                  context.go(Routes.instructorNavigationScreen);
                }
              } else {
                context.go(
                  Routes.postTaskScreen,
                ); //replace with Routes.studentNavigationScreen
              }
            case SplashUnauthenticatedState _:
              await Future.delayed(Duration(milliseconds: 2000));
              if (context.mounted) {
                context.go(Routes.roleSelection);
              }
            case SplashErrorState _:
              context.showSnackBar(state.message, isError: true);
          }
        },
        child: SafeArea(
          child: Column(
            mainAxisAlignment: .center,
            spacing: 32,
            children: [
              Center(
                child: AnyImageView(
                  imagePath:
                      'assets/images/logo.png', //replace later with the real logo image
                  height: 30.sizeSW(),
                  width: 30.sizeSW(),
                ),
              ),
              Center(
                child: Text(
                  "FeedU",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF003D3D),
                  ),
                ),
              ),
              Center(child: LoadingWidget()),
            ],
          ),
        ),
      ),
    );
  }
}
