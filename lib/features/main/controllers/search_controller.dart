import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:gather_sphere/common/models/event_model.dart';
import 'package:get/get.dart';

class SearchScreenController extends GetxController {
  final isLoading = false.obs;
  final searchCon = TextEditingController();
  RxList<EventModel> eventsList = <EventModel>[].obs;

  final RxBool isFirstOpen = true.obs;

  Future<List<EventModel>> searchEventsByName() async {
    isLoading(true);
    eventsList.clear();
    isFirstOpen.value = false;

    final query = searchCon.text.trim();
    
    Query<Map<String, dynamic>> eventsRef = FirebaseFirestore.instance
        .collection('events');

    Query<Map<String, dynamic>> eventsQuery = eventsRef
        .where('name', isGreaterThanOrEqualTo: query);
    
    final eventsDocs = (await eventsQuery.get()).docs;

    for (var doc in eventsDocs) {
      final course = EventModel.fromMap(doc.data(), doc.id);
      eventsList.add(course);
    }

    log(':::::: Events founded by search: ${eventsList.length}.');
    isLoading(false);
    return eventsList;
  }
}