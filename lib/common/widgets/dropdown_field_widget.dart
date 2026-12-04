import 'package:flutter/material.dart';

class DropdownFieldWidget extends StatefulWidget {
  const DropdownFieldWidget({
    super.key,
    required this.items,
    this.hintText,
    this.labelText,
    this.onChange,
    this.validator,
    this.value,
    this.showError = false,
    this.prefixIcon,
    this.isDense = false,
  });

  final List<String> items; // العناصر داخل القائمة المنسدلة
  final String? hintText;
  final String? labelText;
  final String? value;
  final String? Function(String?)? validator;
  final Function(String?)? onChange;
  final bool showError;
  final IconData? prefixIcon;
  final bool isDense;

  @override
  State<DropdownFieldWidget> createState() => _DropdownFieldWidgetState();
}

class _DropdownFieldWidgetState extends State<DropdownFieldWidget> {
  String? selectedValue;

  @override
  void initState() {
    super.initState();
    selectedValue = widget.value;
  }

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      value: selectedValue,
      onChanged: (value) {
        setState(() {
          selectedValue = value;
        });
        if (widget.onChange != null) {
          widget.onChange!(value);
        }
      },
      validator: widget.validator,
      decoration: InputDecoration(
        isDense: widget.isDense,
        hintText: widget.hintText,
        labelText: widget.labelText,
        prefixIcon: widget.prefixIcon != null
            ? Icon(widget.prefixIcon)
            : null,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30.0),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30.0),
          borderSide: const BorderSide(
            width: 1.0,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30.0),
          borderSide: const BorderSide(
            color: Colors.red,
            width: 2.0,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30.0),
          borderSide: widget.showError
              ? const BorderSide(width: 2.0)
              : const BorderSide(color: Colors.grey, width: 1.0),
        ),
      ),
      items: widget.items
          .map(
            (item) => DropdownMenuItem<String>(
              value: item,
              child: Text(item),
            ),
          )
          .toList(),
    );
  }
}
