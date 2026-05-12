import 'package:feedu/core/navigation/routers.dart';
import 'package:feedu/core/utils/validators.dart';
import 'package:feedu/features/role_selection/presentation/widgets/back_ground_card.dart';
import 'package:feedu/features/sign_in/presentation/widgets/button_for_sign.dart';
import 'package:feedu/features/sign_up/presentation/widgets/sign_up_widget.dart';
import 'package:feedu/features/sign_up/presentation/widgets/text_bottun_sign.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:feedu/features/sign_in/presentation/cubit/sign_in_cubit.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';

class SignInFeatureScreen extends HookWidget {
  const SignInFeatureScreen({super.key});
  //final String role;

  @override
  Widget build(BuildContext context) {
    final formKey = GlobalKey<FormState>();
    final cubit = context.read<SignInCubit>();
    final emailController = useTextEditingController();
    final passwordController = useTextEditingController();
    return Scaffold(
        resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.manual,
          padding: EdgeInsets.symmetric(vertical: 90),
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                padding:  EdgeInsets.only(
            top: 80,
            left: 26,
            right: 26,
            bottom: 24,
          ),
                  child: Text(
                    "Sign In ",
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
                            hint: "",
                            controller: passwordController,
                            obscureText: true,
                            textInputAction: TextInputAction.next,
                            validator: Validators.validatePassword,
                          ),
                            Align(
                            alignment: Alignment.centerLeft,
                            child: TextButton(
                              onPressed: () {
                                  FocusScope.of(context).unfocus();
                                context.push(Routes.forgetpassword);
                              },
                              child: Text(
                                "Forgot Password?",
                                style: TextStyle(
                                  color: Color(0xff5A35F5),
                                  fontWeight: FontWeight.w600,
                                  fontSize: 10,
                                ),
                              ),
                            ),
                          ),

                       
                          
                          

                      
                          ButtonForSign(
                            text: "Sign In",
                            onPressed: () {
                               if (!formKey.currentState!.validate()) {
                          return;
                        }   FocusScope.of(context).unfocus();
                              context.push(Routes.roleSelection);
                            },
                          ),
                         

                          // reapeted here
                          // here only show for the student instructer not show here any things
                       Gap(8),
                          TextBottunSign(
                            generalText: "You don't have a account?",
                            textToClick: 'Sign Up',
                            onPressed: () {
                              FocusScope.of(context).unfocus();
                              context.go(Routes.signIn);
                            },
                          ),
                          /*  if (role =="student"){ 
                          
                           return TextBottunSign(
                            generalText: "You don't have a account?",
                            textToClick: 'Sign Up',
                            onPressed: () {
                              context.go(Routes.signIn);
                            },
                          );} */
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
 /*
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
                          ),*/