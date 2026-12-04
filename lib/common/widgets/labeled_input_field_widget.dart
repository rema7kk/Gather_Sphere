import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gather_sphere/common/widgets/input_field_widget.dart';

class LabeledInputFieldWidget extends StatelessWidget {
  final String label; // النص الذي يمثل العنوان
  final Color labelColor; // لون النص الخاص بالعنوان
  final Widget? prefixIcon; // أيقونة البداية (اختيارية)
  final Widget? suffixIcon; // أيقونة النهاية (اختيارية)
  final int maxLines; // عدد الأسطر
  final TextEditingController? controller; // للتحكم في النص
  final String? Function(String?)? validator; // دالة التحقق من صحة الإدخال
  final Color fillColor; // لون خلفية صندوق الإدخال
  final Color borderColor; // لون الحدود
  final String? hintText; // النص التلميحي داخل صندوق الإدخال
  final Color? hintColor; // النص التلميحي داخل صندوق الإدخال
  final Color inputTextColor; // لون النص الذي سيتم إدخاله
  final bool readOnly;
  final void Function()? onTap;
  final TextInputType? keyboardType;
  final String? initialValue;
  final bool isDense;
  final bool isPassword;

  const LabeledInputFieldWidget({
    super.key,
    required this.label,
    this.labelColor = Colors.black,
    this.prefixIcon,
    this.suffixIcon,
    this.maxLines = 1,
    this.controller,
    this.validator,
    this.fillColor = Colors.white,
    this.borderColor = Colors.grey,
    this.hintText,
    this.hintColor,
    this.inputTextColor = Colors.black,
    this.readOnly = false,
    this.onTap,
    this.keyboardType,
    this.initialValue,
    this.isDense = true,
    this.isPassword = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            color: labelColor,
          ),
        ),
        SizedBox(height: 3.h),

        InputFieldWidget(
          controller: controller,
          maxLines: maxLines,
          hintText: hintText ?? '',
          isDense: isDense,
          fieldRadius: 20,
          fillColor: fillColor,
          inputTextColor: inputTextColor,
          readOnly: readOnly,
          onTap: onTap,
          keyboardType: keyboardType,
          initialValue: initialValue,
          prefixIcon: prefixIcon,
          suffixIcon: suffixIcon,
          isPassword: isPassword,
          // borderColor: borderColor,
          alignHintAsLabel: false,
          hintColor: hintColor,
          validator: validator,
        ),

        // TextFormField(
        //   controller: controller,
        //   maxLines: maxLines,
        //   validator: validation,
        //   style: TextStyle(color: inputTextColor),
          
        //   readOnly: readOnly,
        //   onTap: onTap,
        //   initialValue: initialValue,
        //   keyboardType: keyboardType,
        //   decoration: InputDecoration(
        //     hintText: hintText,
        //     hintStyle: TextStyle(color: hintColor ?? Colors.grey),
        //     prefixIcon: prefixIcon,
        //     suffixIcon: suffixIcon,
        //     suffixIconConstraints: const BoxConstraints(maxWidth: 50, minWidth: 40),
        //     filled: true,
        //     isDense: true,
        //     fillColor: fillColor,
        //     border: OutlineInputBorder(
        //       borderRadius: BorderRadius.circular(20),
        //       borderSide: BorderSide(color: borderColor),
        //     ),
        //     enabledBorder: OutlineInputBorder(
        //       borderRadius: BorderRadius.circular(20),
        //       borderSide: BorderSide(color: borderColor),
        //     ),
        //     focusedBorder: OutlineInputBorder(
        //       borderRadius: BorderRadius.circular(20),
        //       borderSide: BorderSide(color: Theme.of(context).primaryColor),
        //     ),
        //   ),
        // ),
      ],
    );
  }
}