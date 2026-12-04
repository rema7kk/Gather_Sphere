import 'dart:developer';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gather_sphere/common/models/event_model.dart';
import 'package:intl/intl.dart';
import 'package:remixicon/remixicon.dart';

import '../../../common/widgets/placeholder_image.dart';

class EventWidget extends StatelessWidget {
  const EventWidget({super.key, required this.event, this.onTap});

  final EventModel event;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    // final controller = Get.find<ScheduleController>();
    return Card(
      color: Colors.white,
      margin: EdgeInsets.symmetric(horizontal: 5.w, vertical: 5.h),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap ?? () {
          log(':::::::: pressed');
        },
        child: Container(
          height: 114.h,
          padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 5.h),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // -- image
              Container(
                padding: EdgeInsets.all(4.sp),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8.r),
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      offset: const Offset(0, 5),
                      blurRadius: 10,
                      color: const Color(0X00000000).withOpacity(0.15),
                    )
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: CachedNetworkImage(
                    imageUrl: event.pictures.isNotEmpty
                        ? event.pictures.first
                        : '',
                    width: 135.w,
                    height: 95.h,
                    fit: BoxFit.cover,
                    placeholder: (context, url) => SizedBox(
                      width: 135.w,
                      height: 95.h,
                      child: LinearProgressIndicator(
                        color: Theme.of(context)
                            .primaryColorLight
                            .withOpacity(0.15),
                        backgroundColor: Colors.grey.shade100,
                      ),
                    ),
                    errorListener: (value) {},
                    errorWidget: (context, url, error) =>
                        const PlaceholderImage(),
                  ),
                ),
              ),
              SizedBox(width: 10.w),
          
              // -- description, start date and city
              Expanded(
                child: Container(
                  height: 103.h,
                  padding: EdgeInsets.symmetric(horizontal: 7.w, vertical: 5.h),
                  child: SingleChildScrollView(
                    child: ConstrainedBox(
                      constraints: BoxConstraints(minHeight: 93.h), // يمنع مشاكل التقلص
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          // -- title and description
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // -- title
                              Text(
                                event.title,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w500),
                              ),
            
                              // -- description
                              Text(
                                event.description,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),                        
            
                          // -- date and city
                          Wrap(
                            alignment: WrapAlignment.spaceBetween,
                            runSpacing: 4.h,
                            spacing: 10.w,
                            children: [
                              Text(
                                DateFormat('yyyy-MM-dd').format(event.startDate),
                                style: TextStyle(color: Colors.grey[600]),
                              ),
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(Remix.map_pin_2_line, size: 18.sp, color: Colors.grey[600]),
                                  SizedBox(width: 3.w),
                                  Text(
                                    event.city,
                                    style: TextStyle(color: Colors.grey[600]),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            
            ],
          ),
        ),
      ),
    );
  }
}
