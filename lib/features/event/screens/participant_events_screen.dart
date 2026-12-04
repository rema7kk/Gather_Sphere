import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gather_sphere/common/widgets/no_data_found.dart';
import 'package:gather_sphere/features/event/controllers/user_events_controller.dart';
import 'package:gather_sphere/features/event/screens/create_event_screen.dart';
import 'package:gather_sphere/features/event/screens/display_event_screen.dart';
import 'package:get/get.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../common/models/event_model.dart';
import '../../../common/widgets/app_header.dart';
import '../controllers/participant_events_controller.dart';
import '../widgets/event_widget.dart';

class ParticipantEventsScreen extends StatelessWidget {
  const ParticipantEventsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ParticipantEventsController());
    
    return RefreshIndicator(
      displacement: 100.h,
      onRefresh: () => controller.fetchUserEvents(),
      child: Scaffold(
        appBar: const AppHeader(text: 'Your Event'),
      
        body:  Obx(() => Skeletonizer(
          enabled: controller.isLoading.value,
          child: !controller.isLoading.value && controller.userEvents.isEmpty
            ? const NoDataFound(title: "You have no events.")
            : ListView.builder(
                padding: EdgeInsets.symmetric(vertical: 15.h),
                // physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemCount: controller.isLoading.value ? 5 : controller.userEvents.length,
                itemBuilder: (context, index) {
                  return EventWidget(
                    onTap: () {
                      log('::::::: Edit event: ${controller.userEvents[index].docId}');
                      Get.to(() => DisplayEventScreen(event: controller.userEvents[index]))?.then((value) => controller.fetchUserEvents());
                    },
                    event: controller.isLoading.value ? EventModel.fakeEvent()
                      : controller.userEvents[index],
                  );
                },
              ),
        )),
      ),
    );
  }
}