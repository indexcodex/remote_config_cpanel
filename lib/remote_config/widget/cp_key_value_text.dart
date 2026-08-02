import 'package:flutter/material.dart';

class CpKeyValueText extends StatelessWidget {
  const CpKeyValueText(
    this.configKey,
    this.configValue, {
    this.labelWidth = 100,
    this.margin = const EdgeInsets.only(top: 16),
    super.key,
  });

  final String configKey;
  final dynamic configValue;
  final double? labelWidth;
  final EdgeInsetsGeometry? margin;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: margin,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(width: labelWidth, child: Text(configKey)),
          Flexible(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Text('$configValue'),
            ),
          ),
        ],
      ),
    );
  }
}
