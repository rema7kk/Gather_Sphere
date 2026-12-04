import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class SettingItemWidget extends StatelessWidget {
  final Widget? iconWidget;
  final String title;
  final TextStyle? titleStyle;
  final String? subTitle;
  final TextStyle? subTitleStyle;
  final String? data;
  final double? height;
  final EdgeInsets? padding;
  final EdgeInsets? margin;
  final bool showTrailingArrow;
  final Decoration? decoration;
  final void Function()? onTap;
  final Widget? trailing;
  final double verticalVisualDensity;
  final int? titleMaxLines;

  const SettingItemWidget({
    super.key,
    required this.title,
    this.titleStyle,
    this.subTitle,
    this.subTitleStyle,
    this.iconWidget,
    this.data,
    this.height,
    this.padding,
    this.margin,
    this.showTrailingArrow = true,
    this.decoration,
    this.onTap,
    this.trailing,
    this.verticalVisualDensity = -2,
    this.titleMaxLines = 1,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      // decoration: AppDecoration.cardButton1,
      // color: AppColors.red,
      height: height,
      margin: margin ?? EdgeInsets.only(bottom: 14.h),
      child: Ink(
        decoration: decoration ?? ShapeDecoration(
          color: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15.h),
          ),
          shadows: const [
            BoxShadow(
              color: Color(0x0C000000),
              blurRadius: 20,
              offset: Offset(0, 5),
              spreadRadius: 0,
            ),
          ]
        ),
        child: ListTile(
            shape:  RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15.r),
            ),
            contentPadding: padding ?? EdgeInsets.symmetric(horizontal: 15.w, vertical: 2.h),
            onTap: onTap ?? (){},
            leading: iconWidget,
            trailing: trailing ?? (showTrailingArrow? Icon(Icons.arrow_forward_ios_outlined, size: 16.sp) : null),
            visualDensity: VisualDensity(vertical: verticalVisualDensity),
            
            subtitle: subTitle != null
                ? Padding(
                  padding: EdgeInsets.only(bottom: 5.h),
                  child: Text(subTitle!.tr, style: subTitleStyle),
                )
                : null,
            titleAlignment: ListTileTitleAlignment.center,
            title: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(
                  child: Text(
                    title.tr,
                    maxLines: titleMaxLines,
                    style: titleStyle ?? Theme.of(context).textTheme.titleMedium,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),

                if (data != null) ...[
                  SizedBox(width: 20.w),
                  Flexible(
                    child: Text(
                      data!,
                      overflow: TextOverflow.ellipsis,
                      style: Get.textTheme.bodyMedium
                      // ?.copyWith(
                      //   fontSize: (Get.textTheme.bodyMedium?.fontSize ?? 14) - 2,
                      // ),
                    ),
                  ),
                ]
              ],
            ),
          ),
        ),
    );
  }
}
