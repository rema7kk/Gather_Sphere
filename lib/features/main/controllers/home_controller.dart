import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:gather_sphere/common/models/event_model.dart';
import 'package:gather_sphere/common/widgets/app_header.dart';
import 'package:gather_sphere/helpers/app_helper.dart';
import 'package:get/get.dart';

import '../../../loading_controller.dart';


class HomeController extends GetxController {
  final RxBool isLoading = true.obs;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final loadingController = Get.find<LoadingController>();
  var latestEvents = <EventModel>[].obs;

  @override
  void onReady() {
    fetchLatestEvents();
    super.onReady();
  }
  
  Future<void> fetchLatestEvents() async {
    try {
      isLoading(true);
      QuerySnapshot querySnapshot = await _firestore
          .collection('events')
          .orderBy('createdAt', descending: true)
          .limit(5)
          .get();
          
      latestEvents.assignAll(querySnapshot.docs.map((doc) {
        return EventModel.fromMap(doc.data() as Map<String, dynamic>, doc.id);
      }).toList());
      log('::::: Success get latest events: ${latestEvents.length}');
    } catch (e) {
      AppHelper.showToastSnackBar(message: "Failed to fetch events: $e", isError: true);
    } finally {
      isLoading(false);
    }
  }
}