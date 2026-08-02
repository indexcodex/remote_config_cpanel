import 'package:flutter/material.dart';

class CPCheckbox extends StatefulWidget {
  const CPCheckbox({
    required this.onChanged,
    required this.label,
    this.checked = false,
    super.key,
    this.margin,
  });

  final void Function(bool isChecked)? onChanged;
  final String label;
  final EdgeInsetsGeometry? margin;
  final bool checked;

  @override
  State<CPCheckbox> createState() => _CPCheckboxState();
}

class _CPCheckboxState extends State<CPCheckbox> {
  bool isChecked = false;

  void _onChanged() {
    isChecked = !isChecked;
    widget.onChanged?.call(isChecked);
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    isChecked = widget.checked;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: widget.margin,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Checkbox.adaptive(value: isChecked, onChanged: (_) => _onChanged()),
          const SizedBox(width: 8),
          GestureDetector(onTap: _onChanged, child: Text(widget.label)),
        ],
      ),
    );
  }
}
