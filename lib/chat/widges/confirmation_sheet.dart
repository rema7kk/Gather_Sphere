import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../chat_colors.dart';
import 'common_sheet_button.dart';
import 'x_mark_button.dart';

class ConfirmationSheet extends StatelessWidget {
  final String desc;
  final String buttonTitle;
  final Color? buttonBackColor;
  final Color? buttonTextColor;
  final Function() onTap;

  const ConfirmationSheet({
    super.key,
    required this.desc,
    required this.buttonTitle,
    this.buttonBackColor,
    this.buttonTextColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      children: [
        Container(
          decoration: const ShapeDecoration(
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.vertical(top: Radius.circular(30))),
            color: ChatColors.white,
          ),
          padding: const EdgeInsets.all(25),
          child: SafeArea(
            top: false,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  children: [
                    Spacer(),
                    XMarkButton(color: ChatColors.black),
                  ],
                ),
                const Text("Are You Sure?",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: ChatColors.black,
                    )),
                const SizedBox(height: 15),
                Text(desc,
                    style: const TextStyle(
                      color: ChatColors.lightBlack,
                      fontSize: 14,
                    )),
                const SizedBox(height: 40),
                CommonSheetButton(
                  buttonTitle: buttonTitle,
                  onTap: () {
                    Get.back();
                    onTap();
                  },
                  buttonBackColor: buttonBackColor,
                  buttonTextColor: buttonTextColor,
                ),
                // GestureDetector(
                //   onTap: () {
                //     Get.back();
                //     onTap();
                //   },
                //   child: Container(
                //     alignment: Alignment.center,
                //     margin: const EdgeInsets.only(bottom: 30),
                //     decoration: ShapeDecoration(
                //       color: buttonBackColor ?? ChatColors.primaryColor,
                //       shape: RoundedRectangleBorder(
                //           borderRadius: BorderRadius.circular(12)),
                //       // color: color ?? CColors.primaryColor,
                //     ),
                //     height: 50,
                //     width: double.infinity,
                //     child: Text(
                //       buttonTitle,
                //       style: TextStyle(
                //         fontSize: 16,
                //         fontWeight: FontWeight.bold,
                //         color: buttonTextColor ?? ChatColors.white,
                //       ),
                //     ),
                //   ),
                // )
              ],
            ),
          ),
        ),
      ],
    );
  }
}
