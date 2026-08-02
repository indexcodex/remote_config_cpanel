import 'package:flutter/material.dart';

class CustomVisibility extends StatelessWidget {
  const CustomVisibility({
    required this.child,
    super.key,
    this.visible = false,
  });

  final bool visible;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return visible ? child : const SizedBox.shrink();
  }
}
