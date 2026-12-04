import 'dart:developer';

import 'package:carousel_slider/carousel_slider.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gather_sphere/common/models/event_model.dart';
import 'package:gather_sphere/common/widgets/app_header.dart';
import 'package:gather_sphere/features/event/screens/create_event_screen.dart';
import 'package:gather_sphere/features/main/controllers/home_controller.dart';
import 'package:gather_sphere/features/event/widgets/latest_event_widget.dart';
import 'package:gather_sphere/features/event/widgets/event_widget.dart';
import 'package:gather_sphere/features/main/screens/search_screen.dart';
import 'package:gather_sphere/helpers/pref_helper.dart';
import 'package:get/get.dart';
import 'package:remixicon/remixicon.dart';
import 'package:skeletonizer/skeletonizer.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:remixicon/remixicon.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../../../chat/screens/chats_screen.dart';
import '../../../common/enums/user_type_enum.dart';
import '../../../common/widgets/main_drawer.dart';
import '../../event/screens/display_event_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final controller = Get.put(HomeController());
  final _scaffoldKey = GlobalKey<ScaffoldState>();
  final ScrollController _scrollController = ScrollController();
  final CarouselSliderController _carouselController = CarouselSliderController();
  Color appBarColor = const Color(0xFFFFF3E0); // لون برتقالي ناعم
  int currentPage = 0;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (_scrollController.offset > 350) {
      // تجاوز قائمة الأحداث الأخيرة
      if (appBarColor != Colors.white) {
        setState(() {
          appBarColor = Colors.white;
        });
      }
    } else {
      // داخل قائمة الأحداث
      if (appBarColor != const Color(0xFFFFF3E0)) {
        setState(() {
          appBarColor = const Color(0xFFFFF3E0);
        });
      }
    }
  }


  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      displacement: 100.h,  
      onRefresh: () async {
        await controller.fetchLatestEvents();
      },
      child: Scaffold(
        key: _scaffoldKey,
        appBar: AppHeader(
          text: 'Home',
          backgroundColor: appBarColor,
          firstIcon: Row(
            children: [
              CircleAvatar(
                backgroundColor: const Color(0xFFE7E7E7),
                child: IconButton(
                  onPressed: () => Get.to(() => const SearchScreen()),
                  icon: const Icon(Remix.search_line),
                ),
              ),
              
              if (PrefHelper.getUserType() != UserTypeEnum.admin)
                SizedBox(width: 5.w),

              if (PrefHelper.getUserType() != UserTypeEnum.admin)
                CircleAvatar(
                  backgroundColor: const Color(0xFFE7E7E7),
                  child: IconButton(
                    onPressed: () {
                      Get.to(() => const ChatsScreen());
                    },
                    icon: const Icon(Remix.chat_1_line),
                  ),
                ),
            ],
          ),
          lastIcon: CircleAvatar(
            backgroundColor: const Color(0xFFE7E7E7),
            child: IconButton(
              onPressed: () {
                if (_scaffoldKey.currentState?.isDrawerOpen ?? false) {
                  _scaffoldKey.currentState?.closeDrawer();
                } else {
                  _scaffoldKey.currentState?.openDrawer();
                }
              },
              icon: const Icon(Remix.menu_3_fill),
            ),
          ),
        ),

        drawer: const MainDrawer(),
        floatingActionButton: PrefHelper.getUserType() == UserTypeEnum.orginaizer ? FloatingActionButton(
          onPressed: () => Get.to(() => const CreateEventScreen()),
          backgroundColor: const Color(0xFFE7E7E7),
          child: const Icon(Icons.add),
        ) : null,

        body: SingleChildScrollView(
          controller: _scrollController,
          physics: const AlwaysScrollableScrollPhysics(),
          child: Column(
            children: [
              // -- latest events slider
              Container(
                height: 370.h,
                padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 25.h),
                color: const Color(0xFFFFF3E0),
                child: Obx(() {
                  final isLoading = controller.isLoading.value;
        
                  return Column(
                    children: [
                      Expanded(
                        child: Skeletonizer(
                          enabled: isLoading,
                          child: CarouselSlider.builder(
                            carouselController: _carouselController,
                            options: CarouselOptions(
                              height: 350.h, // ارتفاع السلايدر
                              autoPlay: controller.latestEvents.isNotEmpty, // تشغيل تلقائي
                              autoPlayInterval: const Duration(seconds: 4), // المدة بين كل تمريرة
                              enlargeCenterPage: true, // جعل العنصر في الوسط أكبر قليلاً
                              viewportFraction: 0.85, // حجم العرض لكل عنصر
                              // enableInfiniteScroll: controller.latestEvents.isNotEmpty,
                              onPageChanged: (index, reason) {
                                setState(() {
                                  currentPage = index;
                                  // log('message: $index');
                                });
                              },
                            ),
                            itemCount: isLoading ? 2 : controller.latestEvents.length,
                            // itemCount: 0,
                            itemBuilder: (context, index, realIndex) {
                              if (!isLoading && controller.latestEvents.isEmpty) {
                                return const Center(child: Text('No events found'));
                              }
                              
                              return Padding(
                                padding: EdgeInsets.symmetric(horizontal: 8.w),
                                child: LatestEventWidget(
                                  event: isLoading
                                      ? EventModel.fakeEvent()
                                      : controller.latestEvents[index],
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
        
                      if (isLoading || controller.latestEvents.isNotEmpty)
                        AnimatedSmoothIndicator(
                          activeIndex: currentPage,
                          count: isLoading ? 2 : controller.latestEvents.length,
                          effect: ExpandingDotsEffect(
                            dotHeight: 8,
                            dotWidth: 8,
                            activeDotColor: Colors.orange.shade700,
                            dotColor: Colors.orange.shade300,
                          ),
                        ),
                    ]
                  );
                }),
              ),
              // 20.verticalSpace,
        
              Obx(() => Skeletonizer(
                enabled: controller.isLoading.value,
                child: ListView.builder(
                  padding: EdgeInsets.symmetric(vertical: 20.h),
                  physics: const NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemCount: controller.isLoading.value ? 2 : controller.latestEvents.length,
                  itemBuilder: (context, index) {
                    return EventWidget(
                      onTap: controller.isLoading.value
                          ? null
                          : () async {
                            final result = await Get.to(() => DisplayEventScreen(
                              event: controller.latestEvents[index]));

                            if (result == true) {
                              controller.fetchLatestEvents();
                            }
                          },
                      event: controller.isLoading.value ? EventModel.fakeEvent()
                        : controller.latestEvents[index],
                    );
                  },
                ),
              )),
            ],
          ),
        ),
      ),
    );
  }
}

