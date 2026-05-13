import 'package:feedu/core/navigation/routers.dart';
import 'package:feedu/core/utils/validators.dart';
import 'package:feedu/features/role_selection/presentation/widgets/back_ground_card.dart';
import 'package:feedu/features/sign_in/presentation/widgets/button_for_sign.dart';
import 'package:feedu/features/sign_up/presentation/widgets/information_password_widget.dart';
import 'package:feedu/features/sign_up/presentation/widgets/sign_up_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:feedu/features/forget_password/presentation/cubit/forgetpassword_cubit.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';

class ForgetPasswordFeatureScreen extends HookWidget {
  const ForgetPasswordFeatureScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final _ = context.read<ForgetPasswordCubit>();
    final formKey = GlobalKey<FormState>();
    final emailController = useTextEditingController();
    final passwordController = TextEditingController();
    final confirmPasswordController = TextEditingController();

    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          padding: EdgeInsets.symmetric(vertical: 90),
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.only(
                    top: 80,
                    left: 26,
                    right: 26,
                    bottom: 24,
                  ),
                  child: Text(
                    "Forgot Password ",
                    style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                  ),
                ),

                BackGroundCard(
                  children: [
                    Form(
                      key: formKey,

                      child: Column(
                        children: [
                          SignUpWidget(
                            label: "Email",
                            hint: "",
                            controller: emailController,
                            keyboardType: TextInputType.emailAddress,
                            textInputAction: TextInputAction.next,
                            validator: Validators.validateEmail,
                            obscureText: false,
                          ),

                          Gap(14),

                          SignUpWidget(
                            label: "Password",
                            optionalWidget: InformationPasswordWidget(),
                            hint: "",
                            controller: passwordController,
                            obscureText: true,
                            textInputAction: TextInputAction.next,
                            validator: Validators.validatePassword,
                          ),

                          Gap(12),

                          SignUpWidget(
                            label: "Confirm Password",
                            hint: " ",
                            controller: confirmPasswordController,
                            obscureText: true,
                            textInputAction: TextInputAction.done,
                            validator: (value) {
                              return Validators.validateMatchingPassword(
                                passwordOne: passwordController.text,
                                passwordTwo: value ?? '',
                              );
                            }, // chick if its good or not
                          ),

                          Gap(16),

                          ButtonForSign(
                            text: "Reset Password",
                            onPressed: () {
                              if (!formKey.currentState!.validate()) {
                                return;
                              }
                              FocusScope.of(context).unfocus();
                              context.push(Routes.roleSelection);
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
