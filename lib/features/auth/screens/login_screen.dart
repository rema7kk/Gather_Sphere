import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gather_sphere/common/widgets/app_primary_button.dart';
import 'package:gather_sphere/features/auth/controllers/login_controller.dart';
import 'package:get/get.dart';

import '../../../common/widgets/input_field_widget.dart';
import '../../../helpers/validator_helper.dart';
import 'signup_screen.dart';


class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginScreen> {

  final loginController = Get.put(LoginController());

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: Colors.white,
      body: Center(
        child: ListView(
          shrinkWrap: true,
          padding: EdgeInsets.all(20.r),
          children: [
            Form(
              key: loginController.formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Sign in",
                    style: TextStyle(
                      fontSize: 30.sp,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  10.verticalSpace,

                  Text(
                    "Welcome back!",
                    style: TextStyle(fontSize: 17.sp),
                    textAlign: TextAlign.center,
                  ),
                  20.verticalSpace,

                  const Divider(),
                  50.verticalSpace,

                  // Email
                  InputFieldWidget(
                    controller: loginController.emailController,
                    hintText: 'Email',
                    validator: ValidatorHelper.emailValidator,
                    prefixIcon: const Icon(Icons.email),
                  ),
        
                  20.verticalSpace,
                  // Password
                  InputFieldWidget(
                    controller: loginController.passwordController,
                    hintText: 'Password',
                    isPassword: true,
                    validator: ValidatorHelper.passwordValidator,
                    prefixIcon: const Icon(Icons.lock),
                  ),
                ],
              ),
            ),
        
        
            TextButton(
              onPressed: () {
                // Get.off(() => ForgotPasswordScreen());
                // Navigator.pushNamed(context, '/forgotpassword');
              },
              child: const Text(
                "Forgot Password?",
                style: TextStyle(
                  // color: Colors.blue,
                ),
              ),
            ),
            20.verticalSpace,
        
            AppPrimaryButton(
              text: 'Sign in',
              btnColor: Theme.of(context).primaryColor,
              // textColor: Colors.white,
              width: double.infinity,
              onPressed: loginController.submitLoginButton,
            ),
            20.verticalSpace,
        
            _buildSignupText(),
          ],
        ),
      ),
    );
  }

  Widget _buildSignupText() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text("Don't have an account?"),
        TextButton(
          onPressed: () {
            Get.to(() => const SignupScreen());
          },
          child: const Text(
            "Sign up",
            // style: TextStyle(color: Colors.blue),
          ),
        ),
      ],
    );
  }
}
