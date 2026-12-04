import 'package:flutter/material.dart';

class AppPrimaryButton extends StatelessWidget {
  const AppPrimaryButton({
    super.key,
    required this.text,
    this.height = 50,
    this.width,
    this.isLoading = false,
    this.onPressed,
    this.btnColor,
    this.textColor,
    this.padding,
    this.constraints,
  });

  final String text;
  final bool isLoading;
  final double? height;
  final double? width;
  final void Function()? onPressed;
  final Color? btnColor;
  final Color? textColor;
  final EdgeInsets? padding;
  final BoxConstraints? constraints;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      constraints: constraints,
      child: FilledButton(
        onPressed: isLoading ? null : onPressed,
        style: FilledButton.styleFrom(
          backgroundColor: btnColor ?? Theme.of(context).primaryColor,
          shape: const StadiumBorder(),
          padding: padding,
        ),
        child: isLoading
            ? const SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator( strokeWidth: 2),
              )
            : Text(
                text,
                style: TextStyle(fontSize: 16, color: textColor),
              ),
      ),
    );
  }
}
