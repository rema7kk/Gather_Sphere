import 'package:flutter/material.dart';

class PlaceholderImage extends StatelessWidget {
  final double width;
  final double height;
  final String text;
  final BorderRadius? borderRadius;
  final TextAlign? textAlign;
  final double? fontSize;
  final void Function()? onTap;


  const PlaceholderImage({
    super.key,
    this.width = 200.0,
    this.height = 200.0,
    this.text = 'Image',
    this.borderRadius,
    this.textAlign,
    this.fontSize = 16,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        borderRadius: borderRadius,
        color: Colors.grey[300], // Background color similar to placeholder
      ),
      child: InkWell(
        onTap: onTap ?? () {},
        borderRadius: borderRadius,
        child: Center(
          child: Text(
            text,
            textAlign: textAlign,
            style: TextStyle(
              height: 1.7,
              color: Colors.grey[700], // Text color similar to placeholder
              fontSize: fontSize,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}
