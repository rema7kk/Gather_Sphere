import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:gather_sphere/common/models/event_model.dart';
import 'package:get/get.dart';

import '../../../helpers/app_helper.dart';
import '../../../loading_controller.dart';
import '../../auth/screens/login_screen.dart';

class UserEventsController extends GetxController {
  final RxBool isLoading = true.obs;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final loadingController = Get.find<LoadingController>();
  var userEvents = <EventModel>[].obs;

  @override
  void onReady() {
    fetchUserEvents();
    super.onReady();
  }
  
  Future<void> fetchUserEvents() async {
    try {
      final currentUserId = FirebaseAuth.instance.currentUser?.uid;
      if (currentUserId == null) {
        await AppHelper.showReLoginDialog();
        await FirebaseAuth.instance.signOut();
        Get.offAll(() => const LoginScreen());
        return;
      }

      isLoading(true);
      QuerySnapshot querySnapshot = await _firestore
          .collection('events')
          .orderBy('createdAt', descending: true)
          .where('userId', isEqualTo: currentUserId)
          .get();
          
      userEvents.assignAll(querySnapshot.docs.map((doc) {
        return EventModel.fromMap(doc.data() as Map<String, dynamic>, doc.id);
      }).toList());
      log('::::: Success get latest events: ${userEvents.length}');
    } catch (e) {
      AppHelper.showToastSnackBar(message: "Failed to fetch events: $e", isError: true);
    } finally {
      isLoading(false);
    }
  }
}