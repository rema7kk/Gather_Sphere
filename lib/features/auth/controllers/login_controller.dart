import 'dart:developer';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:gather_sphere/core/services/network_info_service.dart';
import 'package:gather_sphere/loading_controller.dart';
import 'package:get/get.dart';

import '../../../common/models/user_model.dart';
import '../../../helpers/app_helper.dart';
import '../../../helpers/pref_helper.dart';
import '../../main/controllers/user_data_controller.dart';
import '../../main/screens/home_screen.dart';

class LoginController extends GetxController {
  final RxBool isLoading = false.obs;
  final loadingController = Get.find<LoadingController>();

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  @override
  void onClose() {
    // emailController.dispose();
    // passwordController.dispose();
    super.onClose();
  }

  Future<void> submitLoginButton () async {
    if (!(formKey.currentState?.validate() ?? false)) return;

    // isLoading.value = true;
    loadingController.showLoading();

    final uid = await loginUser(
      emailController.text.trim(),
      passwordController.text,
    );

    if (uid != null) {
      final userData = await UserModel.getUserInfoById(uid);
      if (userData != null && userData.isActive == false) {
        loadingController.hideLoading();
        await FirebaseAuth.instance.signOut();
        AppHelper.showResultDialog( title: 'Account Disabled', desc: 'Your account is disabled. Please contact support.');
        return;
      }
      Get.find<UserDataController>().userData.value = userData;
      PrefHelper.setUserData(userData);
      
      log("::::: Success get userData: $userData");

      if (userData != null) {
        // -- send the user device token to firebase
        userData.updateUserToken();

        // -- store the user type in cache
        PrefHelper.setUserType(userData.type);

        // if (userData.type == UserTypeEnum.orginaizer) {
        //   // Get.offAll(() => const MainScreen());
        // } else {
        //   // -- subscribe the admin in adminTopic to receive admin notifications
        //   if (userData.type == UserTypeEnum.admin) {
        //     // FireNotificationService.instance.subscribeToTopicNotification('adminTopic');
        //   }
        //   // Get.offAll(() => const TaMainScreen());
        // }
        Get.offAll(() => const HomeScreen());
      } else {
        AppHelper.showToastSnackBar(message: 'User data not found. Please contact support.');
      }
    }
    loadingController.hideLoading();
    // isLoading.value = false;
  }

  // ======================= firebase functions ==================================//
  Future<String?> loginUser(String email, String password) async {
    try {
      if (await NetworkInfoService().isConnected) {
        final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
          email: email,
          password: password,
        );

        log("::::: Success Login Student Credential");
        return credential.user!.uid;
      } else {
        AppHelper.showToastSnackBar(message: "You have not internet");
      }
    } on FirebaseAuthException catch (e) {
      log(' --- Error: ${e.message}');
      AppHelper.showToastSnackBar(message: AppHelper.handleFirebaseException(e), isError: true);
    } catch (e) {
      log(' --- Error: $e');
      AppHelper.showToastSnackBar(message: "Unexpected error!, try again.", isError: true);
    }
    return null;
  }
}