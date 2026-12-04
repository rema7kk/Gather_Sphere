import 'package:flutter/material.dart';

import '../chat_colors.dart';

class CommonSheetButton extends StatelessWidget {
  final String buttonTitle;
  final VoidCallback onTap;
  final Color? buttonBackColor;
  final Color? buttonTextColor;

  const CommonSheetButton(
      {super.key,
      required this.buttonTitle,
      required this.onTap,
      this.buttonBackColor,
      this.buttonTextColor});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        alignment: Alignment.center,
        margin: const EdgeInsets.only(bottom: 30),
        decoration: ShapeDecoration(
          color: buttonBackColor ?? ChatColors.primaryColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        height: 50,
        width: double.infinity,
        child: Text(
          buttonTitle,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: buttonTextColor ?? ChatColors.white,
          ),
        ),
      ),
    );
  }
}
