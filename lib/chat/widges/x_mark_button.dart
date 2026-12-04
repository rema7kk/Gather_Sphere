import 'package:flutter/material.dart';
import 'package:get/get.dart';

class XMarkButton extends StatelessWidget {
  const XMarkButton({super.key, this.color});
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Get.back();
      },
      child: CircleAvatar(
        radius: 15,
        backgroundColor: color?.withOpacity(0.1) ?? Colors.white.withOpacity(0.1),
        foregroundColor: color?.withOpacity(0.5) ?? Colors.white.withOpacity(0.5),
        child: const Icon(Icons.close_rounded, size: 18),
      ),
    );
  }
}
