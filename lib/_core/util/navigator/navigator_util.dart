import 'package:flutter/widgets.dart';

class NavigatorUtil {
  Map<String, dynamic> args(BuildContext context) {
    return ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>;
  }
}
