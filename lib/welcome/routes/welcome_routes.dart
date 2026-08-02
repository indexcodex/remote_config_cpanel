import 'package:dart_client/welcome/screen/welcome_main_screen.dart';
import 'package:flutter/material.dart';

Map<String, Widget Function(BuildContext)> welcomeRoutes = {
  '/welcome': (context) => const WelcomeMainScreen(),
};
