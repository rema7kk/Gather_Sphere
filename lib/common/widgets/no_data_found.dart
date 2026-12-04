import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/utils.dart';

class NoDataFound extends StatelessWidget {
  final String title;
  final bool? isLoading;
  final bool showIcon;

  const NoDataFound({
    super.key,
    this.title = 'No data found',
    this.isLoading,
    this.showIcon = true,
  });

  @override
  Widget build(BuildContext context) {
    return !(isLoading ?? false)
        ? Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (showIcon) ...[
                  SizedBox(
                    width: ScreenUtil().screenWidth * 0.7,
                    child: Image.asset("assets/images/no_data.png"),
                  ),
                  30.verticalSpace,
                ],

                Text(
                  title.tr,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                  ),
                ),
              ],
            ),
          )
        : Container();
  }
}
