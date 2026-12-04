import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:gather_sphere/core/services/network_info_service.dart';
import 'package:gather_sphere/features/main/screens/home_screen.dart';
import 'package:get/get.dart';

import '../../../common/enums/user_type_enum.dart';
import '../../../common/models/user_model.dart';
import '../../../helpers/app_helper.dart';
import '../../../helpers/pref_helper.dart';
import '../../../loading_controller.dart';
import '../../main/controllers/user_data_controller.dart';

class SignupController extends GetxController {
  final RxBool isLoading = false.obs;
  final loadingController = Get.find<LoadingController>();
  
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  TextEditingController nameController = TextEditingController();
  TextEditingController usernameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPsswordController = TextEditingController();
  RxString accountType = "".obs;

  @override
  void onClose() {
    nameController.dispose();
    usernameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPsswordController.dispose();
    super.onClose();
  }

  Future<void> submitRegisterSignUpButton () async {
    try {
      if (!(formKey.currentState?.validate() ?? false)) return;
      
      // isLoading.value = true;
      loadingController.showLoading();

      final userData = UserModel(
        name: nameController.text.trim(),
        username: usernameController.text.trim(),
        email: emailController.text.trim(),
        password: passwordController.text,
        type: UserTypeEnum.values.byName(accountType.value.toLowerCase()),
        deviceToken: '',
        createAt: DateTime.now(),
      );
      String? uid = await registerUser(userData);
      

      if (uid != null) {
        // -- store the user type in cache
        PrefHelper.setUserType(UserTypeEnum.values.byName(accountType.value.toLowerCase()));
        userData.uid = uid;
        Get.find<UserDataController>().userData.value = userData;
        PrefHelper.setUserData(userData);
        
        // Get.offAll(() => const CreatedAccountScreen());
        Get.offAll(() => const HomeScreen());
      }
    } catch (e) {
      log(" ??????? : $e");

      // SHOW ERROR SNACKBAR
      AppHelper.showToastSnackBar(message: "Unexpected error! Please try again.", isError: true);
    }
    // isLoading.value = false;
    loadingController.hideLoading();
  }


  // ======================= firebase functions ==================================//
  Future<String?> registerUser(UserModel user) async {
    try {
      if (await NetworkInfoService().isConnected) {
        // 1. Create the user using FirebaseAuth
        final credential = await FirebaseAuth.instance.createUserWithEmailAndPassword(
          email: user.email,
          password: user.password ?? "123456", // Default password if not provided
        );

        // 2. Update the user's display name in FirebaseAuth
        await credential.user!.updateDisplayName(user.name);

        // 3. Run a transaction to store additional user information in Firestore
        FirebaseFirestore firestore = FirebaseFirestore.instance;
        await firestore.runTransaction((transaction) async {
          // 4. Define the document reference where user data will be stored
          DocumentReference userDocRef = firestore.collection('users').doc(credential.user!.uid);

          // 5. Store user data in Firestore within the transaction
          transaction.set(userDocRef, user.toMap());
        }).then((_) {
          log("::::: Success: Created user Credential and Stored Data in Firestore");
        }).catchError((error) async {
          // If storing data in Firestore fails, delete the created user account
          await credential.user!.delete();
          log(" ??????? Transaction failed: $error. User account deleted.");
          throw Exception("Failed to store user data. Account creation has been rolled back.");
        });

        // 6. Return the user's UID if everything is successful
        return credential.user!.uid;
      } else {
        // Show a message if there is no internet connection
        AppHelper.showToastSnackBar(message: "You have not internet");
      }
    } on FirebaseAuthException catch (e) {
      // Handle FirebaseAuth-specific errors
      log(' ????? Code: ${e.code} -- messgae: ${e.message}');
      AppHelper.showToastSnackBar(message: AppHelper.handleFirebaseException(e), isError: true);
    } catch (e) {
      // Handle any other unexpected errors
      log(' ??????? : $e');
      AppHelper.showToastSnackBar(message: "Unexpected error! Please try again.", isError: true);
    }

    // Return null if the process failed
    return null;
  }
}