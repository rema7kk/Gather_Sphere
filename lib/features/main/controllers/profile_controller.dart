import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:gather_sphere/common/models/event_model.dart';
import 'package:gather_sphere/common/models/user_model.dart';
import 'package:gather_sphere/common/widgets/app_header.dart';
import 'package:gather_sphere/core/services/network_info_service.dart';
import 'package:gather_sphere/helpers/app_helper.dart';
import 'package:get/get.dart';

import '../../../common/widgets/check_password_widget.dart';
import '../../../loading_controller.dart';
import '../../auth/screens/login_screen.dart';


class ProfileController extends GetxController {
  final RxBool isLoading = true.obs;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final loadingController = Get.find<LoadingController>();
  
  Rx<UserModel?> userData = Rx(null);
  RxBool isUpdateAvailable = false.obs;

  final formKey = GlobalKey<FormState>();
  TextEditingController nameController = TextEditingController();
  TextEditingController usernameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();


  @override
  void onInit() {
    super.onInit();
    nameController.addListener(() => checkUpdateAvailable());
    usernameController.addListener(() => checkUpdateAvailable());
    emailController.addListener(() => checkUpdateAvailable());
    passwordController.addListener(() => checkUpdateAvailable());
  }

  @override
  void onReady() {
    fetchUserData();
    super.onReady();
  }

  @override
  void onClose() {
    nameController.dispose();
    usernameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }

  bool checkUpdateAvailable() {
    if (nameController.text.trim() != userData.value?.name || usernameController.text.trim() != userData.value?.username || emailController.text.trim() != userData.value?.email || passwordController.text.isNotEmpty) {
      isUpdateAvailable.value = true;
    } else {
      isUpdateAvailable.value = false;
    }
    log(' ::: Is Update Available: ${isUpdateAvailable.value}');
    return isUpdateAvailable.value;
  }

  void fillFormWithUserData() {
    nameController.text = userData.value?.name ?? '';
    usernameController.text = userData.value?.username ?? '';
    emailController.text = userData.value?.email ?? '';
    // passwordController.text = 
  }
  
  Future<void> fetchUserData() async {
    try {
      final currentUserId = FirebaseAuth.instance.currentUser?.uid;
      if (currentUserId == null) {
        await AppHelper.showReLoginDialog();
        await FirebaseAuth.instance.signOut();
        Get.offAll(() => const LoginScreen());
        return;
      }

      isLoading(true);
      NetworkInfoService().isConnected.then((value) {
        if (!value) {
          AppHelper.showToastSnackBar(message: 'No Internet');
          isLoading(false);
        }
      });

      final userDoc = await _firestore.collection('users')
        .doc(currentUserId).get();

      if (userDoc.exists && userDoc.data() != null) {
        userData.value = UserModel.fromMap(userDoc.data()!, currentUserId);
        userData.value?.uid = currentUserId;
        fillFormWithUserData();
        log('::::: Success get latest events: ${userDoc.data()}');
      } else {
        AppHelper.showToastSnackBar(message: 'Some thing error! Try again..');
      }
    } catch (e) {
      AppHelper.showToastSnackBar(message: "Failed to fetch events: $e", isError: true);
    } finally {
      isLoading(false);
    }
  }

  Future<bool> submitUpdateButton(BuildContext context) async {
    if (!(formKey.currentState?.validate() ?? false)) return false;

    isLoading.value = true;
    try {
      if (await NetworkInfoService().isConnected) {
        final currentUser = FirebaseAuth.instance.currentUser;
       
        if (emailController.text.trim() != currentUser?.email || passwordController.text.isNotEmpty) {
          final isSuccessChecked = await getAndAuthPasswordFromUser(context);

          if (isSuccessChecked == true) {
            if (emailController.text.trim() != currentUser?.email) {
              await updateUserEmail(context, emailController.text.trim());
              // userData.value?.email = emailController.text.trim();
              emailController.text = currentUser?.email ?? '';
            }

            if (passwordController.text.isNotEmpty) {
              await updateUserPassword(context, passwordController.text);
              passwordController.text = "";
            }
          } else {
            isLoading.value = false;
            return false;
          }
        }

        Map<String, dynamic> updatedData = {
          'name': nameController.text.trim(),
          'username': usernameController.text.trim(),
          'email': emailController.text.trim(),
        };

        await _firestore.collection('users').doc(currentUser!.uid).update(updatedData);
        await currentUser.updateDisplayName('${updatedData[ 'firstName' ]} ${updatedData[ 'lastName' ]}');
        
        AppHelper.showToastSnackBar(message: "The data has been modified successfully", isSuccess: true);
        userData.value?.name = nameController.text.trim();
        userData.value?.username = usernameController.text.trim();
        
        fillFormWithUserData();
        passwordController.text = "";        
        isLoading.value = false;
        isUpdateAvailable = false.obs;

        return true;
      } else {
        AppHelper.showToastSnackBar(message: "You have not internet", isError: true);
      }
    } on FirebaseException catch(e) {
      AppHelper.showToastSnackBar(message: e.message ?? '', isError: true);
    } catch (e){
      log('  ?????? submitSaveChangesButton: $e');
      AppHelper.showToastSnackBar(message: "Unexpected error!, try again.", isError: true);
    }
    isLoading.value = false;
    return false;
  }

  Future<void> updateUserEmail(BuildContext context, String newEmail) async {
    final currentUser = FirebaseAuth.instance.currentUser;
    await currentUser?.verifyBeforeUpdateEmail(newEmail);
    AppHelper.showResultDialog(
      title: 'Success Alert',
      desc: 'We have sent a verification link to the new email to verify the email.\nOpen the link to change your account email',
    );
  }

  Future<void> updateUserPassword(BuildContext context, String newPassword) async {
    final currentUser = FirebaseAuth.instance.currentUser;
    await currentUser?.updatePassword(newPassword);
  }

  Future<bool?> getAndAuthPasswordFromUser(BuildContext context) async {
    return await showDialog(
      context: context,
      builder: (context) {
        Get.put(CheckPasswordController());
        return CheckPasswordWidget(
          onCorrectCheck: (String password) {
            // userPassword = password;
          },
        );
      },
    ).then((value) {
      Get.delete<CheckPasswordController>();
      return value;
    });
  }
}