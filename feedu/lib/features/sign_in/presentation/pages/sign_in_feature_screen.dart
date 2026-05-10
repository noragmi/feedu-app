import 'package:feedu/core/extensions/font_extensions.dart';
import 'package:feedu/core/navigation/routers.dart';
import 'package:feedu/core/utils/validators.dart';
import 'package:feedu/features/role_selection/presentation/widgets/back_ground_card.dart';
import 'package:feedu/features/sign_in/presentation/widgets/button_for_sign.dart';
import 'package:feedu/features/sign_in/presentation/widgets/text_field_box.dart';
import 'package:feedu/features/sign_up/presentation/widgets/text_bottun_sign.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:feedu/features/sign_in/presentation/cubit/sign_in_cubit.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';

class SignInFeatureScreen extends HookWidget {
  const SignInFeatureScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final formKey = GlobalKey<FormState>();
    final cubit = context.read<SignInCubit>();
    final emailController = useTextEditingController();
    final passwordController = useTextEditingController();
    return Scaffold(
      body: SafeArea(
        //   maintainBottomViewPadding: false,
        child: SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.manual,
          padding: EdgeInsets.symmetric(vertical: 90),
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 26),
                  child: Text(
                    "Sign In ",
                    style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                  ),
                ),
                Gap(16),
                BackGroundCard(
                  children: [
                    Form(
                      key: formKey,

                      child: Column(
                        children: [
                          TextFieldBox(
                            hint: 'example@gmail.com',
                            label: 'Email :',
                            obscureText: false,
                            controller: emailController,
                            keyboardType: TextInputType.emailAddress,
                            validator: Validators.validateEmail,
                            textInputAction: TextInputAction.next,
                          ),
                          TextFieldBox(
                            hint: '  ',
                            label: 'Password :',
                            obscureText: false,
                            controller: passwordController,
                            keyboardType: TextInputType.visiblePassword,
                            validator: Validators.validatePassword,
                            textInputAction: TextInputAction.done,
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 26),
                            child: Text(
                              "Sign In ",
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),

                          Gap(5),
                          ButtonForSign(
                            text: "Sign In",
                            onPressed: () {
                              context.push(Routes.roleSelection);
                            },
                          ), // reapeted here
                          // here only show for the student instructer not show here any things
                          TextBottunSign(
                            generalText: "You don't have a account?",
                            textToClick: 'Sign Up',
                            onPressed: () {
                              context.go(Routes.signIn);
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
