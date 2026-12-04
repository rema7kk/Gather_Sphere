import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:gather_sphere/common/models/event_model.dart';
import 'package:get/get.dart';

import '../../../helpers/app_helper.dart';
import '../../../loading_controller.dart';
import '../../auth/screens/login_screen.dart';
import '../../main/controllers/user_data_controller.dart';

class ParticipantEventsController extends GetxController {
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
      userEvents.clear();
      final userId = Get.find<UserDataController>().userData.value?.uid;
      if (userId == null) {
        await AppHelper.showReLoginDialog();
        await FirebaseAuth.instance.signOut();
        Get.offAll(() => const LoginScreen());
        return;
      }

      isLoading(true);

      List<String> eventsIds = Get.find<UserDataController>().userData.value?.participatingEventsIds ?? [];
      for (String eventId in eventsIds) {
        final event = await _firestore.collection('events').doc(eventId).get();
        if (event.exists) {
          userEvents.add(EventModel.fromMap(event.data() as Map<String, dynamic>, event.id));
        }
      }
      log('::::: Success get latest events: ${userEvents.length}');
    } catch (e) {
      AppHelper.showToastSnackBar(message: "Failed to fetch events: $e", isError: true);
    } finally {
      isLoading(false);
    }
  }
}