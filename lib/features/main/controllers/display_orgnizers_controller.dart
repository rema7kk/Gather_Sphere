import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:gather_sphere/common/models/event_model.dart';
import 'package:gather_sphere/common/models/user_model.dart';
import 'package:get/get.dart';

import '../../../helpers/app_helper.dart';

class DisplayOrgnizersController extends GetxController {
  final isLoading = false.obs;
  final searchCon = TextEditingController();
  // RxList<EventModel> eventsList = <EventModel>[].obs;
  RxList<UserModel> orginizersList = <UserModel>[].obs;

  // final RxBool isFirstOpen = true.obs;

  @override
  void onInit() {
    super.onInit();
    getOrginizers();
  }

  Future<List<UserModel>> getOrginizers() async {
    isLoading(true);
    orginizersList.clear();

    Query<Map<String, dynamic>> orginizersRef = FirebaseFirestore.instance
        .collection('users')
        .where('type', isEqualTo: 'orginaizer');

    final orginizersDocs = (await orginizersRef.get()).docs;

    for (var doc in orginizersDocs) {
      final orginizer = UserModel.fromMap(doc.data(), doc.id);
      orginizersList.add(orginizer);
    }

    log(':::::: Orginizers data: ${orginizersDocs.length}.');
    isLoading(false);
    return orginizersList;
  }

  Future<void> stopOrginizer(String orginizerId, bool isActive) async {
    try {
      if (orginizerId.isEmpty) return;

      final confirm = await AppHelper.showConfirmationDialog(
        body: isActive
            ? "Are you sure you want to stop this organizer?"
            : "Are you sure you want to start this organizer?",
        yesBtnColor: isActive? Colors.red : Colors.green
      );
      if (confirm != true) return;

      isLoading(true);
      
      await FirebaseFirestore.instance.collection('users').doc(orginizerId).update({'isActive': !isActive});();
      getOrginizers();
      isLoading(false);
    } catch (e) {
      isLoading(false);
      AppHelper.showToastSnackBar(message: "Failed to delete orginizer. Try again", isError: true);
    }
  }

  // Future<List<EventModel>> searchEventsByName() async {
  //   isLoading(true);
  //   eventsList.clear();
  //   isFirstOpen.value = false;

  //   final query = searchCon.text.trim();
    
  //   Query<Map<String, dynamic>> eventsRef = FirebaseFirestore.instance
  //       .collection('events');

  //   Query<Map<String, dynamic>> eventsQuery = eventsRef
  //       .where('name', isGreaterThanOrEqualTo: query);
    
  //   final eventsDocs = (await eventsQuery.get()).docs;

  //   for (var doc in eventsDocs) {
  //     final course = EventModel.fromMap(doc.data(), doc.id);
  //     eventsList.add(course);
  //   }

  //   log(':::::: Events founded by search: ${eventsList.length}.');
  //   isLoading(false);
  //   return eventsList;
  // }
}