import 'dart:developer';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gather_sphere/common/enums/user_type_enum.dart';
import 'package:gather_sphere/common/widgets/app_primary_button.dart';
import 'package:gather_sphere/features/auth/controllers/login_controller.dart';
import 'package:gather_sphere/features/auth/controllers/signup_controller.dart';
import 'package:gather_sphere/features/auth/screens/login_screen.dart';
import 'package:get/get.dart';

import '../../../common/widgets/dropdown_field_widget.dart';
import '../../../common/widgets/input_field_widget.dart';
import '../../../helpers/validator_helper.dart';


class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _LoginPageState();
}

class _LoginPageState extends State<SignupScreen> {
  final signupController = Get.put(SignupController());


  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: ListView(
            shrinkWrap: true,
            // padding: EdgeInsets.fromLTRB(20.r, ScreenUtil().statusBarHeight + 10.r, 20.r, 10.r),
            padding: EdgeInsets.symmetric(horizontal: 20.r, vertical: 15.r),
            children: [
              Form(
                key: signupController.formKey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Sign up",
                      style: TextStyle(
                        fontSize: 30.sp,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    10.verticalSpace,
            
                    Text(
                      "Discover a world full of exciting and memorable events!",
                      style: TextStyle(fontSize: 17.sp),
                      textAlign: TextAlign.center,
                    ),
                    20.verticalSpace,
            
                    const Divider(),
                    35.verticalSpace,
            
                    // Name
                    InputFieldWidget(
                      controller: signupController.nameController,
                      hintText: 'Name',
                      validator: ValidatorHelper.emptyValidator,
                      prefixIcon: const Icon(Icons.person),
                      isDense: true,
                    ),
                    15.verticalSpace,
                    
                    // Username
                    InputFieldWidget(
                      controller: signupController.usernameController,
                      hintText: 'Username',
                      validator: ValidatorHelper.emptyValidator,
                      prefixIcon: const Icon(Icons.alternate_email),
                      isDense: true,
                    ),
                    15.verticalSpace,
                    
                    // Account type
                    DropdownFieldWidget(
                      items: UserTypeEnum.values.sublist(0, UserTypeEnum.values.length -1).map((e) => e.name.capitalizeFirst!).toList(),
                      // hintText: "Select an option",
                      labelText: "Account type",
                      prefixIcon: Icons.menu,
                      isDense: true,
                      onChange: (value) {
                        signupController.accountType(value);
                      },
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Please select an option";
                        }
                        return null;
                      },
                    ),
                    15.verticalSpace,
            
                    // Email
                    InputFieldWidget(
                      controller: signupController.emailController,
                      hintText: 'Email',
                      validator: ValidatorHelper.emailValidator,
                      prefixIcon: const Icon(Icons.email),
                      isDense: true,
                    ),
                    15.verticalSpace,
          
                    // Password
                    InputFieldWidget(
                      controller: signupController.passwordController,
                      hintText: 'Password',
                      isPassword: true,
                      validator: ValidatorHelper.passwordValidator,
                      prefixIcon: const Icon(Icons.lock),
                      isDense: true,
                    ),
                    15.verticalSpace,
                    
                    // Confirm Password
                    InputFieldWidget(
                      controller: signupController.confirmPsswordController,
                      hintText: 'Confirm Password',
                      isPassword: true,
                      validator: (value) => ValidatorHelper.passwordValidator(
                        value,
                        confirmPass: signupController.passwordController.text,
                      ),
                      prefixIcon: const Icon(Icons.lock),
                      isDense: true,
                    ),
                  ],
                ),
              ),
              35.verticalSpace,
          
              AppPrimaryButton(
                text: 'Sign up',
                btnColor: Theme.of(context).primaryColor,
                // textColor: Colors.white,
                width: double.infinity,
                onPressed: signupController.submitRegisterSignUpButton,
              ),
              20.verticalSpace,
          
              _buildLoginWidget(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLoginWidget() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text("Already have an account?"),
        TextButton(
          onPressed: () {
            log(' ::::::: Previous Route: ${Get.previousRoute}');
            if (Get.previousRoute == '/$LoginScreen') {
              // إذا كانت الصفحة موجودة في الشجرة
              Get.back(); // الرجوع إلى الصفحة إذا كانت مفتوحة بالفعل
            } else {
              // إذا لم تكن الصفحة موجودة في الشجرة
              Get.offAll(() => const LoginScreen());
            }
          },
          child: const Text(
            "Sign in",
            // style: TextStyle(color: Colors.blue),
          ),
        ),
      ],
    );
  }
}
