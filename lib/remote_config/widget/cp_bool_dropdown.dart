import 'package:flutter/material.dart';

class CPBoolDropDown extends StatefulWidget {
  const CPBoolDropDown({
    required this.onChanged,
    this.label,
    this.labelWidth,
    this.spacing,
    this.margin,
    this.initialValue,
    super.key,
  });

  final ValueChanged<bool?> onChanged;
  final String? label;
  final double? labelWidth;
  final double? spacing;
  final EdgeInsetsGeometry? margin;
  final bool? initialValue;

  @override
  State<CPBoolDropDown> createState() => __CPBoolDropDownState();
}

class __CPBoolDropDownState extends State<CPBoolDropDown> {
  List<bool?> dropdownOptions = [null, false, true];

  bool? selectedOption = false;

  @override
  void initState() {
    super.initState();
    selectedOption = widget.initialValue;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: widget.margin,
      child: Row(
        children: [
          SizedBox(
            width: widget.labelWidth,
            child: Text(widget.label ?? 'Label'),
          ),
          SizedBox(width: widget.spacing),
          SizedBox(
            width: 200,
            child: DropdownButtonFormField<bool?>(
              initialValue: selectedOption,
              isExpanded: true,
              padding: const EdgeInsets.only(left: 24),
              style: const TextStyle(color: Colors.grey),
              selectedItemBuilder: (BuildContext context) {
                return dropdownOptions.map((selection) {
                  return Center(
                    child: Text(
                      selection.toString(),
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: Colors.grey),
                    ),
                  );
                }).toList();
              },

              items: dropdownOptions.map((selection) {
                return DropdownMenuItem<bool>(
                  value: selection,
                  child: Center(child: Text(selection.toString())),
                );
              }).toList(),

              decoration: InputDecoration(
                isDense: true,
                contentPadding: EdgeInsets.zero,
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(100),
                  borderSide: const BorderSide(color: Colors.grey),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(100),
                  borderSide: const BorderSide(color: Colors.grey),
                ),
              ),

              onChanged: (value) {
                setState(() => selectedOption = value);
                widget.onChanged.call(value);
              },
            ),
          ),
        ],
      ),
    );
  }
}
