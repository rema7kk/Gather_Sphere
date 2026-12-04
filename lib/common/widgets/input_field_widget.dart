import 'package:flutter/material.dart';

class InputFieldWidget extends StatefulWidget {
  const InputFieldWidget({
    super.key,
    this.controller,
    required this.hintText,
    this.labelText,
    this.validator,
    this.onChange,
    this.isPassword = false,
    this.isPasswordVisible = false,
    this.showError = false,
    this.maxLines = 1,
    this.prefixIcon,
    this.suffixIcon,
    this.keyboardType,
    this.isDense = false,
    this.alignHintAsLabel = true,
    this.onTapOutside,
    this.hintColor,
    this.fieldRadius = 30,
    this.fillColor = Colors.white,
    this.inputTextColor = Colors.black,
    this.readOnly = false,
    this.onTap,
    this.initialValue,
    this.autofocus = false,
  });

  final TextEditingController? controller;
  final String hintText;
  final String? labelText;
  final String? Function(String?)? validator;
  final String? Function(String?)? onChange;
  final bool isPassword;
  final bool isPasswordVisible;
  final bool showError;
  final int maxLines;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final TextInputType? keyboardType;
  final bool isDense;
  final bool alignHintAsLabel;
  final void Function(PointerDownEvent)? onTapOutside;
  final Color? hintColor; 
  final double fieldRadius;
  final Color? fillColor;
  final Color? inputTextColor;
  final bool readOnly;
  final void Function()? onTap;
  final String? initialValue;
  final bool autofocus;

  @override
  State<InputFieldWidget> createState() => _InputFieldWidgetState();
}

class _InputFieldWidgetState extends State<InputFieldWidget> {
  late bool isPasswordVisible;

  @override
  void initState() {
    super.initState();
    isPasswordVisible = widget.isPasswordVisible;
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      maxLines: widget.maxLines,
      keyboardType: widget.keyboardType,
      onChanged: widget.onChange,
      obscureText: widget.isPassword && !isPasswordVisible,
      validator: widget.validator,
      readOnly: widget.readOnly,
      onTap: widget.onTap,
      initialValue: widget.initialValue,
      autofocus: widget.autofocus,
      onTapOutside: widget.onTapOutside ?? (pointer) {
        FocusScope.of(context).unfocus();
      },
      style: TextStyle(color: widget.inputTextColor),
      
      decoration: InputDecoration(
        isDense: widget.isDense,
        hintText: widget.hintText,
        hintStyle: TextStyle(color: widget.hintColor ?? Colors.grey),
        labelText:  widget.labelText ?? (widget.alignHintAsLabel ? widget.hintText : null),
        prefixIcon: widget.prefixIcon != null? Align(
          alignment: Alignment.topCenter, // ضبط الأيقونة في الجزء العلوي
          child: widget.prefixIcon,
        ) : null,
        filled: true,
        fillColor: widget.fillColor,
        prefixIconConstraints: BoxConstraints(
          minWidth: 48,
          maxWidth: 48,
          minHeight: widget.maxLines > 1? widget.maxLines * 25 : 0.0,
          // maxHeight: widget.maxLines * 25,
        ),
        // suffixIconConstraints: const BoxConstraints(maxWidth: 50, minWidth: 40),

        suffixIcon: widget.isPassword
            ? IconButton(
                icon: Icon(isPasswordVisible
                    ? Icons.visibility
                    : Icons.visibility_off),
                onPressed: () {
                  setState(() {
                    isPasswordVisible = !isPasswordVisible;
                  });
                },
              )
            : widget.suffixIcon,
        suffixIconConstraints: BoxConstraints(
          minWidth: 48,
          maxWidth: 48,
          minHeight:  widget.maxLines > 1? widget.maxLines * 25 : 0.0,
          // maxHeight: widget.maxLines * 25,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(widget.fieldRadius),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(widget.fieldRadius),
          borderSide: const BorderSide(
            // color: Theme.of(context).primaryColor,
            width: 1.0,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(widget.fieldRadius),
          borderSide: const BorderSide(
            color: Colors.red,
            width: 2.0,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(widget.fieldRadius),
          borderSide: widget.showError
              ? const BorderSide(width: 2.0)
              : const BorderSide(color: Colors.grey, width: 1.0),
        ),
        // suffixIcon: widget.isPassword
        //     ? IconButton(
        //         icon: Icon(isPasswordVisible
        //             ? Icons.visibility
        //             : Icons.visibility_off),
        //         onPressed: () {
        //           setState(() {
        //             isPasswordVisible = !isPasswordVisible;
        //           });
        //         },
        //       )
        //     : null,
      ),
      
    );
  }
}
