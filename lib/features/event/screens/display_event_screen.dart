import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gather_sphere/chat/screens/view_chat_screen.dart';
import 'package:gather_sphere/common/enums/user_type_enum.dart';
import 'package:gather_sphere/common/models/event_model.dart';
import 'package:gather_sphere/helpers/app_helper.dart';
import 'package:gather_sphere/helpers/pref_helper.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../common/widgets/app_primary_button.dart';
import '../controllers/display_event_controller.dart';

class DisplayEventScreen extends StatefulWidget {
  const DisplayEventScreen({super.key, required this.event});

  final EventModel event;

  @override
  State<DisplayEventScreen> createState() => _DisplayEventScreenState();
}

class _DisplayEventScreenState extends State<DisplayEventScreen> {
  final pageController = PageController(initialPage: 0);

  final controller = Get.put(DisplayEventController());

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.getOrginizerData(widget.event.userId);
    });
  }

  @override
  Widget build(BuildContext context) {
    int picturesLength = widget.event.pictures.length;

    return RefreshIndicator(
      onRefresh: () async {
        await controller.refreshData();
      },
      child: Scaffold(
        // backgroundColor: const Color(0XFFEEEEEE),
        body: GetBuilder<DisplayEventController>(
          init: controller,
          builder: (_) {
            // if (controller.isLoading.value) return const Center(child: CircularProgressIndicator());
            return ListView(
              children: [
                // -- الصور
                SizedBox(
                  height: 250, // يمكنك تعديل الارتفاع حسب الحاجة
                  child: Stack(
                    children: [
                      
                      PageView.builder(
                        itemCount: picturesLength > 0 ? picturesLength : 1,
                        scrollDirection: Axis.horizontal, // التمرير أفقي
                        controller: pageController,
                        itemBuilder: (context, index) {
                          if (picturesLength == 0) {
                            return Image.asset(
                              'assets/images/logo.png',
                              fit: BoxFit.cover,
                              width: double.infinity,
                            );
                          }
                          return CachedNetworkImage(
                            imageUrl: widget.event.pictures[index],
                            fit: BoxFit.cover,
                            width: double.infinity,
                            progressIndicatorBuilder: (context, child, loadingProgress) {
                              // if (loadingProgress.progress == null) return child;
                              return const Center(child: CircularProgressIndicator());
                            },
                            errorWidget: (context, error, stackTrace) {
                              return const Center(child: Icon(Icons.broken_image, size: 50, color: Colors.red));
                            },
                          );
                        },
                      ),
                  
                      Positioned(
                        top: 0,
                        child: IconButton(
                          onPressed: () => Navigator.of(context).pop(),
                          icon: CircleAvatar(
                            backgroundColor: const Color(0XFFf0ecdc),
                            child: Icon(
                              Icons.arrow_back_ios_new,
                              color: Theme.of(context).primaryColor,
                              size: 22,
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: IconButton(
                          onPressed: () {
                            pageController.nextPage(duration: const Duration(milliseconds: 300), curve: Curves.easeInOut);
                          },
                          icon: CircleAvatar(
                            // backgroundColor: Color(0XFFf0ecdc),
                            backgroundColor: Colors.grey[500],
                            radius: 15,
                            child: const Icon(
                              Icons.arrow_forward_ios,
                              color: Colors.white,// Theme.of(context).primaryColor,
                              size: 20,
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: 0,
                        left: 0,
                        child: IconButton(
                          onPressed: () {
                            pageController.previousPage(duration: const Duration(milliseconds: 300), curve: Curves.easeInOut);
                          },
                          icon: CircleAvatar(
                            // backgroundColor: Color(0XFFf0ecdc),
                            backgroundColor: Colors.grey[500],
                            radius: 15,
                            child: const Icon(
                              Icons.arrow_back_ios,
                              color: Colors.white,// Theme.of(context).primaryColor,
                              size: 20,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                  
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildItemWithLabel(label: 'Title', value: widget.event.title),
                      10.verticalSpace,
            
                      _buildItemWithLabel(label: 'Description', value: widget.event.description),
                      10.verticalSpace,
            
                      _buildItemWithLabel(label: 'City', value: widget.event.city),
                      10.verticalSpace,
            
                      _buildItemWithLabel(label: 'Neighbor', value: widget.event.neighbor),
                      10.verticalSpace,
            
                      _buildItemWithLabel(label: 'Start Date', value: DateFormat('yyyy-MM-dd HH:mm a').format(widget.event.startDate).toString()),
                      10.verticalSpace,
            
                      _buildItemWithLabel(label: 'End Date', value: DateFormat('yyyy-MM-dd HH:mm a').format(widget.event.endDate).toString()),
                      30.verticalSpace,
                      
                      if (controller.orginizerData != null) ... [
                        _buildItemWithLabel(label: 'Organizer Name', value: controller.orginizerData?.name ?? ''),
                        10.verticalSpace,

                        _buildItemWithLabel(label: 'Organizer Email', value: controller.orginizerData?.email ?? ''),
                        10.verticalSpace,
                      ],
                      
                      if (PrefHelper.getUserType() == UserTypeEnum.participant) ... [
                        30.verticalSpace,
            
                        if (!(controller.userData?.participatingEventsIds.contains(widget.event.docId) ?? false)) ...[
                          AppPrimaryButton(
                            onPressed: () => controller.joinEvent(widget.event),
                            width: double.infinity,
                            text: 'Participate in this event',
                          ),
                        ] else ... [
                          Row(
                            children: [
                              Expanded(
                                child:  AppPrimaryButton(
                                  onPressed: () => controller.leaveEvent(widget.event.docId),
                                  width: double.infinity,
                                  text: 'Leave Event',
                                  btnColor: Colors.red,
                                ),
                              ),
                              10.horizontalSpace,
                              Expanded(
                                child: AppPrimaryButton(
                                  onPressed: () async {

                                    await controller.getOrginizerData(widget.event.userId);
                                    if (controller.orginizerData == null) {
                                      AppHelper.showToastSnackBar(message: 'Some thing error! Try again..');
                                      return;
                                    }
                                    Get.to(() => ViewChatScreen(user: controller.orginizerData));
                                  },
                                  width: double.infinity,
                                  text: 'Chat Orginizer',
                                ),
                              ),
                            ],
                          )
                        ]
                      ],
                      if (PrefHelper.getUserType() == UserTypeEnum.admin) ... [
                        30.verticalSpace,

                        AppPrimaryButton(
                          onPressed: () => controller.deleteEvent(widget.event.docId),
                          width: double.infinity,
                          text: 'Delete',
                          btnColor: Colors.red,
                        ),
                      ]
                    ],
                  )
                ),
              ],
            );
          }
        ),
      ),
    );
  }

  _buildItemWithLabel({required String label, required String value}) {
    return Text.rich(
      TextSpan(
        style: const TextStyle(fontSize: 16, color: Colors.black),
        children: [
          TextSpan(text: "$label: ", style: const TextStyle(fontWeight: FontWeight.bold)),
          TextSpan(text: value),
        ],
      ),
    );
  }
}