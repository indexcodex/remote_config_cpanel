import 'package:dart_client/test/routes/test_routes.dart';
import 'package:flutter/material.dart';

class TestFacade {
  static Map<String, Widget Function(BuildContext)> routes = testRoutes;
}
