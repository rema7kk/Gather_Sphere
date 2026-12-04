import 'package:cloudinary_dart/transformation/resize/pad.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gather_sphere/common/widgets/input_field_widget.dart';
import 'package:get/get.dart';
import 'package:remixicon/remixicon.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../common/models/event_model.dart';
import '../../../common/widgets/app_header.dart';
import '../../event/screens/display_event_screen.dart';
import '../../event/widgets/event_widget.dart';
import '../controllers/search_controller.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final searchController = Get.put(SearchScreenController());

    return Scaffold(
      // appBar: const AppHeader(text: 'Search'),
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.symmetric(vertical: 15.h),
          children: [
            10.verticalSpace,
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 10.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    alignment: Alignment.centerLeft,
                    // width: MediaQuery.of(context).size.width * 0.23,
                    padding: EdgeInsets.only(right: 4.w),
                    child: ((navigator?.canPop() == true)
                      ? CircleAvatar(
                          backgroundColor: const Color(0xFFE7E7E7),
                          child: IconButton(
                            onPressed: () => Get.back(closeOverlays: true),
                            icon: Icon(
                              Icons.arrow_back_ios_new,
                              semanticLabel: "Back",
                              weight: 0.1,
                              applyTextScaling: true,
                              size: 21.sp,
                            )),
                        )
                      : const SizedBox.shrink()),
                  ),
                  Expanded(
                    child: InputFieldWidget(
                      hintText: 'Write to Search',
                      controller: searchController.searchCon,
                      isDense: true,
                      fillColor: const Color(0xFFE7E7E7).withValues(alpha: 0.6),
                      fieldRadius: 12,
                      prefixIcon: const Icon(Remix.search_line),
                      autofocus: true,
                      alignHintAsLabel: false,
                    ),
                  ),
                  4.horizontalSpace,
              
                  SizedBox(
                    height: 47,
                    child: FilledButton(
                      onPressed: searchController.searchEventsByName,
                      style: FilledButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        backgroundColor: Theme.of(context).primaryColor,
                        padding: EdgeInsets.symmetric(horizontal: 8.w)
                      ),
                      child: const Text('Search'),
                      // icon: const Icon(Remix.search_line),
                    ),
                  ),
                ],
              ),
            ),
            const Divider(),

            Obx(() {
              if (searchController.isFirstOpen.value) {
                return Container(
                  alignment: Alignment.center,
                  padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 40.h),
                  child: const Text('Search for events'),
                );
              }
              if (!searchController.isLoading.value && searchController.eventsList.isEmpty) {
                return Container(
                  alignment: Alignment.center,
                  padding: EdgeInsets.symmetric(horizontal: 10.h, vertical: 40.h),
                  child: const Text('No events found'),
                );
              }
              return Skeletonizer(
                enabled: searchController.isLoading.value,
                child: ListView.builder(
                  padding: EdgeInsets.symmetric(vertical: 20.h),
                  physics: const NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemCount: searchController.isLoading.value ? 4 : searchController.eventsList.length,
                  itemBuilder: (context, index) {
                    return EventWidget(
                      onTap: searchController.isLoading.value
                          ? null
                          : () => Get.to(() => DisplayEventScreen(
                              event: searchController.eventsList[index])),
                      event: searchController.isLoading.value ? EventModel.fakeEvent()
                        : searchController.eventsList[index],
                    );
                  },
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}