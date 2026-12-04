import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:gather_sphere/common/models/event_model.dart';
import 'package:gather_sphere/common/models/user_model.dart';
import 'package:get/get.dart';

import '../../../core/services/network_info_service.dart';
import '../../../helpers/app_helper.dart';
import '../../../loading_controller.dart';
import '../../auth/screens/login_screen.dart';
import '../../main/controllers/user_data_controller.dart';

class DisplayEventController extends GetxController {
  final loadingController = Get.find<LoadingController>();
  final userDataController = Get.find<UserDataController>();
  late UserModel? userData;
  UserModel? orginizerData;

  @override
  void onInit() {
    super.onInit();
    userData = userDataController.userData.value;
    if (userData == null) {
      refreshData();
    }
  }

  Future<void> refreshData({String? orginizerId}) async {
    await userDataController.fetchUserData();
    if (orginizerId != null) {
      await getOrginizerData(orginizerId);
    }
    update();
  }

  Future<void> getOrginizerData(String id) async {
    try {
      if (id.isEmpty) {
        return;
      }

      loadingController.showLoading();
      NetworkInfoService().isConnected.then((value) {
        if (!value) {
          AppHelper.showToastSnackBar(message: 'No Internet');
          loadingController.showLoading();
        }
      });

      final orginizerDoc = await FirebaseFirestore.instance.collection('users')
        .doc(id).get();

      if (orginizerDoc.exists && orginizerDoc.data() != null) {
        orginizerData = UserModel.fromMap(orginizerDoc.data()!, orginizerDoc.id);
        log('::::: Success get orginizer data: ${orginizerDoc.data()}');
        update();
      } else {
        // AppHelper.showToastSnackBar(message: 'Some thing error! Try again..');
      }
    } catch (e) {
      AppHelper.showToastSnackBar(message: "Failed to fetch events: $e", isError: true);
    } finally {
      loadingController.hideLoading();
    }
  }

  Future<void> leaveEvent(String eventId) async {
    try {
      final userId = FirebaseAuth.instance.currentUser?.uid;
      if (userId == null) {
        await AppHelper.showReLoginDialog();
        await FirebaseAuth.instance.signOut();
        Get.offAll(() => const LoginScreen());
        return;
      }

      final confirm = await AppHelper.showConfirmationDialog(body: 'Are you sure you want to leave this event?');
      if (confirm != true) return;
      
      loadingController.showLoading();
      await FirebaseFirestore.instance.collection('users').doc(userId).update({
        'participatingEventsIds': FieldValue.arrayRemove([eventId])
      });
      // Get.back(result: true);
      userData?.participatingEventsIds.remove(eventId);
      update();
      AppHelper.showToastSnackBar(message: "You have left the event successfully!", isSuccess: true);
    } catch (e) {
      AppHelper.showToastSnackBar(message: "Failed to leave event", isError: true);
    }
    loadingController.hideLoading();
  }

  Future<void> joinEvent(EventModel event) async {
    try {
      final eventId = event.docId;
      final userId = FirebaseAuth.instance.currentUser?.uid;
      if (userId == null) {
        await AppHelper.showReLoginDialog();
        await FirebaseAuth.instance.signOut();
        Get.offAll(() => const LoginScreen());
        return;
      }

      if (DateTime.now().isAfter(event.endDate)) {
        AppHelper.showToastSnackBar(message: "Event has ended", isError: true);
        return;
      }

      loadingController.showLoading();
      await FirebaseFirestore.instance.collection('users').doc(userId).update({
        'participatingEventsIds': FieldValue.arrayUnion([eventId])
      });
      // Get.back(result: true);
      userData?.participatingEventsIds.add(eventId);
      update();
      AppHelper.showToastSnackBar(message: "You have joined the event successfully!", isSuccess: true);
    } catch (e) {
      AppHelper.showToastSnackBar(message: "Failed to join event", isError: true);
    }
    loadingController.hideLoading();
  }

  Future<void> deleteEvent(String eventId) async {
    try {
      final confirm = await AppHelper.showConfirmationDialog(body: 'Are you sure you want to delete this event?');
      if (confirm != true) return;
      
      loadingController.showLoading();
      await FirebaseFirestore.instance.collection('events').doc(eventId).delete();
      loadingController.hideLoading();
      Get.back(result: true);
      AppHelper.showToastSnackBar(message: "Event deleted successfully!", isSuccess: true);
    } catch (e) {
      Get.snackbar("Error", "Failed to delete event: $e");
    }
  }
}