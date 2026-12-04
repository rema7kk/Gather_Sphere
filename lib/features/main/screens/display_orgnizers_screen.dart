import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gather_sphere/features/main/controllers/display_orgnizers_controller.dart';
import 'package:get/get.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../common/widgets/app_header.dart';

class DisplayOrgnizersScreen extends StatelessWidget {
  const DisplayOrgnizersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(DisplayOrgnizersController());
    
    return RefreshIndicator(
      onRefresh: controller.getOrginizers,
      child: Scaffold(
        appBar: const AppHeader(text: 'Orginizers'),
        body: ListView(
          children: [
            Obx(() {
              // if (controller.isFirstOpen.value) {
              //   return Container(
              //     alignment: Alignment.center,
              //     padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 40.h),
              //     child: const Text('Search for Orginizers'),
              //   );
              // }
              if (!controller.isLoading.value && controller.orginizersList.isEmpty) {
                return Container(
                  alignment: Alignment.center,
                  padding: EdgeInsets.symmetric(horizontal: 10.h, vertical: 40.h),
                  child: const Text('No Orginizers found'),
                );
              }
              return Skeletonizer(
                enabled: controller.isLoading.value,
                child: ListView.separated(
                  padding: EdgeInsets.symmetric(vertical: 20.h),
                  physics: const NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemCount: controller.isLoading.value ? 4 : controller.orginizersList.length,
                  separatorBuilder: (context, index) => Divider(height: 8.h, endIndent: 20.w, indent: 20.w),
                  itemBuilder: (context, index) {
                    if (controller.isLoading.value) {
                      return ListTile(
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25.r)),
                        title: Skeletonizer(
                          enabled: true,
                          child: Container(height: 20.h, width: 100.w, color: Colors.grey),
                        ),
                        subtitle: Skeletonizer(
                          enabled: true,
                          child: Container(height: 20.h, width: 50.w, color: Colors.grey),
                        ),
                      );
                    }
                    return ListTile(
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.r)),
                      onTap: () => controller.stopOrginizer(
                        controller.orginizersList[index].uid ?? '',
                        controller.orginizersList[index].isActive,
                      ),
                      title: Text(controller.orginizersList[index].name),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(controller.orginizersList[index].username),
                          Text(controller.orginizersList[index].email),
                        ],
                      ),
                      trailing: Card(
                        elevation: 0,
                        color: controller.orginizersList[index].isActive ? Colors.green : Colors.red,
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(controller.orginizersList[index].isActive
                              ? 'Active'
                              : 'Inactive', style: const TextStyle(color: Colors.white)),
                        ),
                      ),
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
