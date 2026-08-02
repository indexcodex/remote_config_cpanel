import 'package:dart_client/test/screen/test_main_screen.dart';
import 'package:dart_client/test/screen/test_sub_screen.dart';
import 'package:flutter/material.dart';

Map<String, Widget Function(BuildContext)> testRoutes = {
  '/test_main_screen': (context) => const TestMainScreen(),
  '/test_sub_screen': (context) => const TestSubScreen(),
};
