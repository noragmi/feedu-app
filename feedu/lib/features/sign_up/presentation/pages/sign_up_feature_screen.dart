import 'package:feedu/core/extensions/context_extensions.dart';
import 'package:feedu/core/navigation/routers.dart';
import 'package:feedu/core/utils/validators.dart';
import 'package:feedu/features/role_selection/presentation/widgets/back_ground_card.dart';
import 'package:feedu/features/sign_in/presentation/widgets/button_for_sign.dart';
import 'package:feedu/features/sign_up/presentation/cubit/sign_up_state.dart';
import 'package:feedu/features/sign_up/presentation/widgets/information_password_widget.dart';
import 'package:feedu/features/sign_up/presentation/widgets/sign_up_widget.dart';
import 'package:feedu/features/sign_up/presentation/widgets/text_bottun_sign.dart';
import 'package:feedu/features/sign_up/presentation/widgets/text_changable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:feedu/features/sign_up/presentation/cubit/sign_up_cubit.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';

class SignUpFeatureScreen extends HookWidget {
  const SignUpFeatureScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final cubit = context.read<SignUpCubit>();
    final formKey = GlobalKey<FormState>();

    final firstNameController = useTextEditingController();
    final lastNameController = useTextEditingController();
    final nationalIdController = useTextEditingController();
    final emailController = useTextEditingController();
    final passwordController = useTextEditingController();
    final confirmPasswordController = useTextEditingController();

    return Scaffold(
      body: BlocListener<SignUpCubit, SignUpState>(
        listener: (context, state) {
          switch (state) {
            case SignUpSuccessState _:
              context.go(
                Routes.studentNavigationScreen,
              ); 
              break;
            case SignUpErrorState _:
              context.showSnackBar(state.message, isError: true);
              break;
          }
        },
        child: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(vertical: 30),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 26),
                  child: Text(
                    "Sign up",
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
                          Row(
                            children: [
                              Expanded(
                                child: SignUpWidget(
                                  label: "First Name",
                                  hint: "Hanoof",
                                  controller: firstNameController,
                                  textInputAction: TextInputAction.next,
                                  validator: Validators.validateRequired,
                                  obscureText: false,
                                ),
                              ),
                              Gap(12),
                              Expanded(
                                child: SignUpWidget(
                                  label: "Last Name",
                                  hint: "Mohammed",
                                  controller: lastNameController,
                                  textInputAction: TextInputAction.next,
                                  validator: Validators.validateRequired,
                                  obscureText: false,
                                ),
                              ),
                            ],
                          ),
                          Gap(14),
                          SignUpWidget(
                            label: "National ID",
                            hint: "1234567890",
                            controller: nationalIdController,
                            keyboardType: TextInputType.number,
                            textInputAction: TextInputAction.next,
                            validator: Validators
                                .validateIdFormat, // need a id limitation
                            obscureText: false,
                          ),
                          Gap(14),
                          SignUpWidget(
                            label: "Email",
                            hint: "example@gmail.com",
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
                          Gap(12),
                          TextChangable(), //Rich text for the policy
                          Gap(7),
                          ButtonForSign(
                            text: "Sign Up",
                            onPressed: () {
                              if (!formKey.currentState!.validate()) {
                                return;
                              }
                              print("Before cubit");
                              cubit.signUpMethod(
                                email: emailController.text,
                                password: passwordController
                                    .text, //does it make a difference if we chose the confirm controller here?
                                firstName: firstNameController.text,
                                lastName: lastNameController.text,
                                nationalId: nationalIdController.text,
                              );
                              print("After cubit");
                            },
                          ),
                          Gap(1),
                          TextBottunSign(
                            generalText: 'Already have an account?',
                            textToClick: 'Sign In',
                            onPressed: () {
                              FocusScope.of(context).unfocus();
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
