
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';


class AppHeader extends StatelessWidget implements PreferredSizeWidget {
  const AppHeader({
    super.key,
    required this.text,
    this.height,
    this.menuItems,
    this.onBackTap,
    this.backgroundColor,
    this.firstIcon,
    this.lastIcon,
  });

  final double? height;
  final String text;
  final List<PopupMenuEntry>? menuItems;
  final void Function()? onBackTap;
  final Color? backgroundColor;
  final Widget? firstIcon;
  final Widget? lastIcon;
  

  @override
  Size get preferredSize => Size.fromHeight(height ?? 60);

  @override
  Widget build(BuildContext context) {
    // final appLangCode = SharedPrefHelpr.langCode;
    return Container(
      color: backgroundColor,
      margin: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top,
        bottom: 0,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      alignment: AlignmentDirectional.bottomCenter,
      width: double.maxFinite,
      height: height,
      child: Row(
        mainAxisSize: MainAxisSize.max,
        // mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            alignment: Alignment.centerLeft,
            width: MediaQuery.of(context).size.width * 0.23,
            child: firstIcon ??
                ((navigator?.canPop() == true)
                    ? CircleAvatar(
                        backgroundColor: const Color(0xFFE7E7E7),
                        child: IconButton(
                          onPressed: onBackTap ??
                              () => Get.back(closeOverlays: true),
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
            child: Center(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                height: 38,
                child: FilledButton(
                  onPressed: () {},
                  style: FilledButton.styleFrom(
                    backgroundColor: const Color(0XFFE7E7E7),
                    foregroundColor: const Color(0XFF0B0B0B),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 17),
                  ),
                  child: Text(text, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                ),
                // Text(
                //   text.tr,
                //   overflow: TextOverflow.ellipsis,
                //   // style: AppTextTheme.lightTextTheme.headlineMedium?.copyWith(
                //   //   color: AppColors.black,
                //   //   fontSize: 21.fSize,
                //   // ),
                // ),
              ),
            ),
          ),

          
          Container(
            width: MediaQuery.of(context).size.width * 0.23,
            alignment: Alignment.centerRight,
            child: lastIcon,
          ),
          // if (menuItems != null)
            // const Spacer(),

          // if (menuItems != null)
          //   SizedBox(
          //     width: 22.h,
          //     height: 32.v,
          //     child: PopupMenuButton(
          //       // color: Colors.green,
          //       padding: EdgeInsets.zero,
          //       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.h)),
          //       // splashRadius: 20.h,
          //       color: AppColors.scaffoldBg,
          //       elevation: 7,
          //       offset: Offset(-25.h, 0),
          //       icon: Icon(Icons.more_vert, color: AppColors.icon, size: 20.h),
          //       itemBuilder: (BuildContext context) => menuItems!,
          //     ),
          //   ),
        ],
      ),
    );
  }
}
