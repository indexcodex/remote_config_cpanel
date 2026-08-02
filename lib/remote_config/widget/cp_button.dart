import 'package:flutter/material.dart';

import '../const/color.dart';

class CpButton extends StatelessWidget {
  const CpButton({
    super.key,
    this.onTap,
    this.color,
    this.margin,
    this.label = 'label',
    this.width = 80,
    this.radius = 4,
  });

  final Color? color;
  final EdgeInsetsGeometry? margin;
  final String label;
  final void Function()? onTap;
  final double width;
  final double radius;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width,
        alignment: Alignment.center,
        margin: margin,
        padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
        decoration: BoxDecoration(
          color: color,
          border: Border.all(color: color ?? kOnTrueColor),
          borderRadius: BorderRadius.all(Radius.circular(radius)),
        ),
        child: Text(label, style: const TextStyle(fontSize: 12)),
      ),
    );
  }
}
