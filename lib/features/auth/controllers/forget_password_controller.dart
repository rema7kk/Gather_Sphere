import 'dart:developer';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:gather_sphere/core/services/network_info_service.dart';
import 'package:gather_sphere/loading_controller.dart';
import 'package:get/get.dart';

import '../../../helpers/app_helper.dart';

class ForgetPasswordController extends GetxController {
  final RxBool isLoading = false.obs;
  final loadingController = Get.find<LoadingController>();

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  TextEditingController emailController = TextEditingController();

  @override
  void onClose() {
    emailController.dispose();
    super.onClose();
  }


  /// إرسال رابط استعادة كلمة السر إلى البريد الإلكتروني
  Future<void> sendPasswordResetEmail() async {
      final email = emailController.text.trim();
    try {
      if (!(formKey.currentState?.validate() ?? false)) return;

      if (await NetworkInfoService().isConnected) {

        // loadingController.showLoading();
        isLoading.value = true;

        final FirebaseAuth auth = FirebaseAuth.instance;
        await auth.sendPasswordResetEmail(email: email);
        AppHelper.showToastSnackBar(message: "Password reset link has been sent to: $email", isSuccess: true);
      } else {
        AppHelper.showToastSnackBar(message: "You have not internet");
      }
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        AppHelper.showToastSnackBar(isError: true, message: "No account found for this email: $email");
      } else {
        AppHelper.showToastSnackBar(isError: true, message:  "Error sending password reset email: $e");
      }
    } catch (e) {
      AppHelper.showToastSnackBar(message: "Error sending password reset email: $e", isError: true);
    }
    // loadingController.hideLoading();
    isLoading.value = false;
  }
}