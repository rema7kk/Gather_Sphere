import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:gather_sphere/core/services/network_info_service.dart';
import 'package:get/get.dart';

import '../../../common/models/user_model.dart';
import '../../../helpers/app_helper.dart';
import '../../../loading_controller.dart';
import '../../auth/screens/login_screen.dart';

class UserDataController extends GetxController {
  final RxBool isLoading = true.obs;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final loadingController = Get.find<LoadingController>();
  
  Rx<UserModel?> userData = Rx(null);

  @override
  void onReady() {
    fetchUserData();
    super.onReady();
  }

  Future<void> fetchUserData() async {
    try {
      final currentUserId = FirebaseAuth.instance.currentUser?.uid;
      if (currentUserId == null) {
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
        userData.value = UserModel.fromMap(userDoc.data()!, userDoc.id);
        userData.value?.uid = currentUserId;
        log('::::: Success get user data: ${userDoc.data()}');

        if (userData.value != null && !userData.value!.isActive) {
          await FirebaseAuth.instance.signOut();
          Get.offAll(() => const LoginScreen());
        }
      } else {
        AppHelper.showToastSnackBar(message: 'Some thing error! Try again..');
      }
    } catch (e) {
      AppHelper.showToastSnackBar(message: "Failed to fetch events: $e", isError: true);
    } finally {
      isLoading(false);
    }
  } 
}