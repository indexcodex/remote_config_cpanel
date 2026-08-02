import 'package:flutter/material.dart';

class CpCrossCheckText extends StatelessWidget {
  const CpCrossCheckText({
    super.key,
    this.checked = false,
    this.label = 'label',
    this.margin,
  });

  final bool checked;
  final String label;
  final EdgeInsetsGeometry? margin;

  Widget get result {
    return Container(
      margin: margin,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            checked ? Icons.check : Icons.close,
            color: checked ? Colors.green : Colors.red,
          ),
          const SizedBox(width: 2),
          Text(label),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return result;
  }
}
