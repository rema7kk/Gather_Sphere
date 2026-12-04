import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gather_sphere/common/models/event_model.dart';
import 'package:gather_sphere/common/widgets/app_primary_button.dart';
import 'package:gather_sphere/common/widgets/labeled_input_field_widget.dart';
import 'package:gather_sphere/features/auth/screens/forget_password_screen.dart';
import 'package:gather_sphere/features/event/controllers/create_event_controller.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:remixicon/remixicon.dart';

import '../../../common/widgets/app_header.dart';
import '../../../helpers/app_helper.dart';
import '../../../helpers/validator_helper.dart';

class CreateEventScreen extends StatefulWidget {
  const CreateEventScreen({super.key, this.editEvent});

  final EventModel? editEvent;

  @override
  State<CreateEventScreen> createState() => _CreateEventScreenState();
}

class _CreateEventScreenState extends State<CreateEventScreen> {
  late CreateEventController controller;

  @override
  void initState() {
    super.initState();
    controller = Get.put(CreateEventController());

    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      if (widget.editEvent != null) {
        controller.titleController.text = widget.editEvent!.title;
        controller.descController.text = widget.editEvent!.description;
        controller.selectedPictures.value = List.from(widget.editEvent!.pictures); //widget.editEvent!.pictures!;
        controller.desiredParticipanstNumberController.text = widget.editEvent!.desiredParticipanstNumber.toString();
        controller.selectedCity.value = widget.editEvent!.city;
        controller.neighborController.text = widget.editEvent!.neighbor;
        controller.startDate.value = widget.editEvent!.startDate;
        controller.endDate.value = widget.editEvent!.endDate;
      }
    });
  }
  @override
  Widget build(BuildContext context) {
    // final createEventController = Get.put(CreateEventController());
    // final controller = Get.put(CreateEventController());
    
    return Scaffold(
      appBar: AppHeader(
        // centerTitle: true,
        // title:
        text: widget.editEvent != null ? 'Edit Event' : 'Create Event',
      ),

      body: ListView(
        padding: EdgeInsets.all(15.r),
        children: [
          Form(key: controller.formKey,
            child: Column(
              children: [
              // Title
                LabeledInputFieldWidget(
                  label: 'Title',
                  hintText: 'Enter the title of your Event',
                  controller: controller.titleController,
                  validator: ValidatorHelper.emptyValidator,
                ),
                15.verticalSpace,  

                // - description
                LabeledInputFieldWidget(
                  label: 'Description',
                  hintText: 'Describe the Event',
                  maxLines: 3,
                  controller: controller.descController,
                  validator: ValidatorHelper.emptyValidator,
                ),
                15.verticalSpace,

                // - Pictures
                LabeledInputFieldWidget(
                  label: 'Pictures',
                  hintText: 'Upload event pictures here',
                  readOnly: true,
                  suffixIcon: const Icon(Remix.image_add_line, color: Colors.grey),
                  onTap: () {
                    // Open the gallery to select images
                    controller.pickImages(); // فتح معرض الصور
                  },
                  validator: (value) {
                    // if (controller.selectedPictures.isEmpty) {
                    //   return "You must upload image/s";
                    // }
                    // return null;
                  },
                ),
                10.verticalSpace,
                
                // عرض الصور المختارة في ListView أفقي
                Obx(() {
                  if (controller.selectedPictures.isEmpty) {
                    return const SizedBox(); // لا تعرض شيئًا إذا لم تكن هناك صور
                  }
                  return SizedBox(
                    height: 120, // ارتفاع ListView
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: controller.selectedPictures.length,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.only(right: 8.0),
                          child: Stack(
                            children: [
                              // عرض الصورة
                              ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: controller.selectedPictures[index].contains('http')? 
                                CachedNetworkImage(
                                  imageUrl: controller.selectedPictures[index],
                                  width: 120,
                                  height: 120,
                                  fit: BoxFit.cover,
                                  errorWidget: (context, error, stackTrace) => const SizedBox(),
                                ) :
                                 Image.file(
                                  File(controller.selectedPictures[index]),
                                  width: 120,
                                  height: 120,
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) => const SizedBox(),
                                ),
                              ),

                              // زر حذف الصورة
                              Positioned(
                                top: 0,
                                right: 0,
                                child: SizedBox(
                                  width: 35,
                                  height: 35,
                                  child: IconButton(
                                    icon: const Icon(Remix.delete_bin_fill, color: Colors.red),
                                    style: IconButton.styleFrom(
                                      shadowColor: Colors.white,
                                      elevation: 1,
                                      padding: const EdgeInsets.all(0)),
                                      onPressed: () {
                                        controller.removeImage(index); // حذف الصورة
                                      },
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  );
                }),
                15.verticalSpace,

                // - Number of this event
                LabeledInputFieldWidget(
                  label: 'Number of this event',
                  hintText: 'Enter the desired number of participants for this event.',
                  controller: controller.desiredParticipanstNumberController,
                  validator: ValidatorHelper.emptyValidator,
                ),
                15.verticalSpace,
                
                // - city
                Obx(() => _buildCitiesDropdownWidget(context)),
                15.verticalSpace,


                // - Neighbor
                LabeledInputFieldWidget(
                  label: 'Neighbor',
                  hintText: 'Enter the event neighbor.',
                  controller: controller.neighborController,
                  validator: ValidatorHelper.emptyValidator,
                ),
                15.verticalSpace,

                // - Start date
                Obx(() => LabeledInputFieldWidget(
                  label: 'Start Date',
                  hintText: controller.startDate.value != null? DateFormat('yyyy-mm-dd hh:mm a').format(controller.startDate.value!) : 'Select date',
                  hintColor: controller.startDate.value != null? Colors.black : null,
                  
                  readOnly: true,
                  onTap: () async {
                    // log('--- selected date: ${controller.selectedDate.value}');
                    final result = await AppHelper.pickDateAndTime(controller.startDate, pickTime: true);
                    if (result) {
                      controller.endDate.value = null;
                    }
                    // log('--- selected date: ${controller.selectedDate.value}');
                  },

                  suffixIcon: const Icon(Remix.calendar_line, color: Colors.grey),
                  validator: (value) {
                    if (controller.startDate.value == null) {
                      return "This field is required";
                    }
                    return null;
                  },
                )),
                15.verticalSpace,
                
                // - End date
                Obx(() => LabeledInputFieldWidget(
                  label: 'End Date',
                  hintText: controller.endDate.value != null? DateFormat('yyyy-mm-dd hh:mm a').format(controller.endDate.value!) : 'Select date',
                  hintColor: controller.endDate.value != null? Colors.black : null,
                  
                  readOnly: true,
                  onTap: () async {
                    // log('--- selected date: ${controller.selectedDate.value}');
                    await AppHelper.pickDateAndTime(controller.endDate, pickTime: true, firstDate: controller.startDate.value);
                    // log('--- selected date: ${controller.selectedDate.value}');
                  },

                  suffixIcon: const Icon(Remix.calendar_line, color: Colors.grey),
                  validator: (value) {
                    if (controller.endDate.value == null) {
                      return "This field is required";
                    }
                    return null;
                  },
                )),
              ],
            ),
          ),

          25.verticalSpace,
          Obx(() => AppPrimaryButton(
            text: widget.editEvent != null? 'Update Event' : 'Create Event',
            onPressed: () {
              controller.submitCreateEventButton(editEvent: widget.editEvent);
            },
            isLoading: controller.isLoading.value,
          )),

          15.verticalSpace,
          if (widget.editEvent != null)
            AppPrimaryButton(
              text: 'Delete Event',
              onPressed: () {
                controller.deleteEvent(widget.editEvent!.docId!);
              },
              btnColor: Colors.red,
              isLoading: controller.isLoading.value,
            )
        ],
      ),
    );
  }
}

List<String> saudiCities = [
  "Riyadh", "Jeddah", "Mecca", "Medina", "Dammam", "Khobar", "Taif", "Tabuk",
  "Abha", "Khamis Mushait", "Hail", "Buraidah", "Najran", "Jazan", "Al Ahsa",
  "Hofuf", "Al Mubarraz", "Yanbu", "Jubail", "Al Khafji", "Arar", "Sakaka",
  "Al Baha", "Rabigh", "Al Wajh", "Umluj", "Qatif", "Ras Tanura", "Wadi Al Dawasir",
  "Sharurah", "Dawadmi", "Al Lith", "Al Bukayriyah", "Al Majma'ah", "Al Qurayyat",
  "Al Ula", "Duba", "Turubah", "Baljurashi", "Ad Dilam", "Hotat Bani Tamim",
  "Al Namas", "Al Jumum", "Al Khurma", "Al Mithnab", "Billasmar", "Tayma",
  "Thadiq", "Thuwal", "Farasan", "Hafar Al Batin", "Layla", "Muhayil", "Ranyah",
  "Samta", "Shaqra", "Tanomah", "Turaif", "Udhailiyah", "Wajh", "Zulfi"
];


Widget _buildCitiesDropdownWidget(BuildContext context) {
    final controller = Get.find<CreateEventController>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('City'),
        SizedBox(height: 3.h),

        DropdownButtonFormField(
          items: saudiCities.map<DropdownMenuItem>((e) {
            return DropdownMenuItem(value: e, child: Text(e));
          }).toList(),
          // alignment: Alignment.center,
          // dropdownColor: Theme.of(context).primaryColor,
          menuMaxHeight: 300,
          value: controller.selectedCity.value.isNotEmpty ? controller.selectedCity.value : null,
          // isDense: true,
          // isExpanded: true,
          
          // iconSize: 0,
          onChanged: (value) {
            controller.selectedCity.value = value ?? '';
          },
          validator: (value) {
            if (value == null || value.isEmpty) {
              return "This field is required";
            }
            return null;
          },
          // controller: controller.,
          // validator: validation,
          // style: TextStyle(color: Colors.white),
          // onTap: onTap,
          decoration: InputDecoration(
            // contentPadding: EdgeInsets.symmetric(horizontal: 15.sp, vertical: 8.sp),
            // isCollapsed: true,
            hintText: 'Select City',
            hintStyle: const TextStyle(color: Colors.grey),
            // prefixIcon: prefixIcon,
            // suffixIcon: Icon(Icons.arrow_drop_down_outlined, size: 30.sp),
            // suffixIconConstraints: const BoxConstraints(maxWidth: 50, minWidth: 40),
            
            filled: true,
            isDense: true,
            fillColor: Colors.white.withOpacity(0.38),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(20),
              borderSide: const BorderSide(color: Colors.grey),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(20),
              borderSide: const BorderSide(color: Colors.grey),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(20),
              borderSide: BorderSide(color: Theme.of(context).primaryColor),
            ),
          ),
        ),
      ],
    );
  }