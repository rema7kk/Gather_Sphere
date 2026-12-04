import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gather_sphere/common/models/event_model.dart';
import 'package:gather_sphere/common/widgets/app_header.dart';
import 'package:get/get.dart';

class LatestEventWidget extends StatelessWidget {
  const LatestEventWidget({super.key, required this.event});

  final EventModel event;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 245.h,
          alignment: Alignment.center,
          child: Container(
            height: 230.h,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18.r),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.2),
                  spreadRadius: 3,
                  blurRadius: 10,
                  offset: const Offset(0, 1),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(18.r),
              child: Image.asset(
                'assets/images/logo.png',
                width: Get.width * 0.8,
                height: 230.h,
                fit: BoxFit.cover,
              ),
            ),
          ),
        ),
        15.verticalSpace,

        Text(
          event.title,
          overflow: TextOverflow.ellipsis,
          style: Theme.of(context)
              .textTheme
              .titleLarge
              ?.copyWith(fontWeight: FontWeight.w600),
        ),
      ],
    );
  }
}