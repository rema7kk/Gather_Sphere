import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../common/widgets/app_primary_button.dart';
import '../../../common/widgets/input_field_widget.dart';
import '../../../helpers/validator_helper.dart';
import '../controllers/forget_password_controller.dart';


class ForgetPasswordScreen extends StatelessWidget {
  const ForgetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final passwordController = Get.put(ForgetPasswordController());
    
    return Scaffold(
      // backgroundColor: Colors.white,
      appBar: AppBar(forceMaterialTransparency: true),
      body: ListView(
        shrinkWrap: true,
        padding: EdgeInsets.all(20.r),
        children: [
          20.verticalSpace,
          
          Text(
            "🔒",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 30.sp,
              fontWeight: FontWeight.w900,
            ),
          ),
          Text(
            "Forgot Your Password?",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 30.sp,
              fontWeight: FontWeight.w900,
            ),
          ),
          15.verticalSpace,
      
          Text(
            "No worries! Enter your email, and we’ll send you a link to reset your password. 😊📩",
            style: TextStyle(fontSize: 17.sp),
            textAlign: TextAlign.center,
          ),
          15.verticalSpace,
      
          const Divider(),
          40.verticalSpace,
      
          Form(
            key: passwordController.formKey,
            child: InputFieldWidget(
              controller: passwordController.emailController,
              hintText: 'Email',
              validator: ValidatorHelper.emailValidator,
              prefixIcon: const Icon(Icons.email),
            ),
          ),
          20.verticalSpace,
      
          Obx(() => AppPrimaryButton(
            text: 'Sign in',
            btnColor: Theme.of(context).primaryColor,
            isLoading: passwordController.isLoading.value,
            // textColor: Colors.white,
            width: double.infinity,
            onPressed: passwordController.sendPasswordResetEmail,
          )),
          20.verticalSpace,
        ],
      ),
    );
  }
}