import 'package:dart_client/welcome/routes/welcome_routes.dart';
import 'package:flutter/material.dart';

class WelcomeFacade {
  static Map<String, Widget Function(BuildContext)> routes = welcomeRoutes;
}
