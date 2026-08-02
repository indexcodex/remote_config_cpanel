import 'package:dart_client/test/test_facade.dart';
import 'package:dart_client/welcome/welcome_facade.dart';
import 'package:flutter/material.dart';

// FLUTTER_CLI_INJECT_ROUTE_PATH
import '../../remote_config/remote_config_facade.dart';

class DartAppRoutes {
  static Map<String, Widget Function(BuildContext)> routes = {}
    // FLUTTER_CLI_INJECT_ROUTE_NAME
    ..addAll(RemoteConfigFacade.routes)
    ..addAll(TestFacade.routes)
    ..addAll(WelcomeFacade.routes);
}
