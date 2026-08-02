import 'package:flutter/material.dart';

class CPTextField extends StatelessWidget {
  const CPTextField({
    super.key,
    this.onChanged,
    this.hintText,
    this.label,
    this.labelWidth,
    this.spacing,
    this.margin,
    this.initialValue,
    this.validator,
  });

  final Function(String value)? onChanged;
  final String? hintText;
  final String? label;
  final double? labelWidth;
  final double? spacing;
  final EdgeInsetsGeometry? margin;
  final String? initialValue;
  final String? Function(String? value)? validator;

  OutlineInputBorder get defaultBorder {
    return OutlineInputBorder(
      borderSide: const BorderSide(color: Colors.grey),
      borderRadius: BorderRadius.circular(100),
    );
  }

  OutlineInputBorder get errorBorder {
    return OutlineInputBorder(
      borderSide: const BorderSide(color: Colors.red),
      borderRadius: BorderRadius.circular(100),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: margin,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(width: labelWidth, child: Text(label ?? 'Label')),
          SizedBox(width: spacing),
          SizedBox(
            width: 200,
            child: TextFormField(
              validator: validator,
              initialValue: initialValue,
              onChanged: onChanged,
              textAlign: TextAlign.center,
              cursorHeight: 12,
              style: const TextStyle(color: Colors.grey, fontSize: 14),
              decoration: InputDecoration(
                errorStyle: const TextStyle(fontSize: 0),
                hintStyle: const TextStyle(color: Colors.grey, fontSize: 14),
                focusedBorder: defaultBorder,
                enabledBorder: defaultBorder,
                errorBorder: errorBorder,
                focusedErrorBorder: errorBorder,
                isDense: true,
                contentPadding: const EdgeInsets.symmetric(vertical: 6),
                hintText: hintText,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
