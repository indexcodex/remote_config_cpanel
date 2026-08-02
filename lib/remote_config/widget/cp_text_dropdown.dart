import 'package:flutter/material.dart';

class CPTextDropDown extends StatefulWidget {
  const CPTextDropDown({
    required this.dropdownOptions,
    required this.onChanged,
    this.label,
    this.labelWidth,
    this.spacing,
    this.margin,
    this.initialValue,
    super.key,
  });

  final ValueChanged<String> onChanged;
  final List<String> dropdownOptions;
  final String? label;
  final double? labelWidth;
  final double? spacing;
  final EdgeInsetsGeometry? margin;
  final String? initialValue;

  @override
  State<CPTextDropDown> createState() => __CPTextDropDownState();
}

class __CPTextDropDownState extends State<CPTextDropDown> {
  List<String> get dropdownOptions {
    return widget.dropdownOptions;
  }

  String selectedOption = '';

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
  void initState() {
    super.initState();

    selectedOption = widget.initialValue ?? dropdownOptions.first;

    widget.onChanged.call(selectedOption);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: widget.margin,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: widget.labelWidth,
            child: Text(widget.label ?? 'Label'),
          ),
          SizedBox(width: widget.spacing),
          SizedBox(
            width: 200,
            child: DropdownButtonFormField<String>(
              initialValue: selectedOption,
              isExpanded: true,
              // icon: const SizedBox.shrink(),
              // iconSize: 0,
              padding: const EdgeInsets.only(left: 24),
              style: const TextStyle(color: Colors.grey),

              selectedItemBuilder: (BuildContext context) {
                return dropdownOptions.map((level) {
                  return Center(
                    child: Text(
                      level,
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: Colors.grey),
                    ),
                  );
                }).toList();
              },

              items: dropdownOptions.map((level) {
                return DropdownMenuItem<String>(
                  value: level,
                  child: Center(child: Text(level)),
                );
              }).toList(),

              decoration: InputDecoration(
                isDense: true,
                contentPadding: EdgeInsets.zero,
                enabledBorder: defaultBorder,
                focusedBorder: defaultBorder,
              ),

              onChanged: (value) {
                if (value != null) {
                  setState(() => selectedOption = value);
                  widget.onChanged.call(value);
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
