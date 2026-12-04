import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gather_sphere/common/widgets/app_primary_button.dart';
import 'package:gather_sphere/common/widgets/labeled_input_field_widget.dart';
import 'package:get/get.dart';
import 'package:get/get_connect/http/src/utils/utils.dart';

import '../../../common/widgets/app_header.dart';
import '../../../helpers/validator_helper.dart';
import '../controllers/profile_controller.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final profileController = Get.put(ProfileController());

    return RefreshIndicator(
      displacement: 100.h,
      onRefresh: profileController.fetchUserData,
      child: Scaffold(
        appBar: const AppHeader(text: 'Profile'),
        body: Obx(
          () {
            if (profileController.isLoading.value) {
              return const Center(child: CircularProgressIndicator());
            }
            
            return Form(
              key: profileController.formKey,
              child: ListView(
                padding: EdgeInsets.all(15.r),
                children: [
                  // Name
                  LabeledInputFieldWidget(
                    controller: profileController.nameController,
                    label: 'Name',
                    hintText: 'Name',
                    validator: ValidatorHelper.emptyValidator,
                    prefixIcon: const Icon(Icons.person),
                    isDense: false,
                  ),
                  20.verticalSpace,
              
                  // Username
                  LabeledInputFieldWidget(
                    controller: profileController.usernameController,
                    label: 'Username',
                    hintText: 'Username',
                    validator: ValidatorHelper.emptyValidator,
                    prefixIcon: const Icon(Icons.alternate_email),
                    isDense: false,
                  ),
                  20.verticalSpace,
              
                  // Email
                  LabeledInputFieldWidget(
                    controller: profileController.emailController,
                    label: 'Email',
                    hintText: 'Email',
                    validator: ValidatorHelper.emailValidator,
                    prefixIcon: const Icon(Icons.email),
                    isDense: false,
                  ),
                  20.verticalSpace,
              
                  // Password
                  LabeledInputFieldWidget(
                    controller: profileController.passwordController,
                    label: 'Password',
                    hintText: 'Password',
                    isPassword: true,
                    validator: (value) => ValidatorHelper.passwordValidator(value, isRequired: false),
                    prefixIcon: const Icon(Icons.lock),
                    isDense: false,
                  ),
                  50.verticalSpace,
              
                  Obx(() => AppPrimaryButton(
                    text: "Update",
                    isLoading: profileController.isLoading.value,
                    onPressed: profileController.isUpdateAvailable.value
                        ? () => profileController.submitUpdateButton(context)
                        : null,
                  )),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
