import 'package:flutter/material.dart';

import 'routes/remote_config_routes.dart';

class RemoteConfigFacade {
  static Map<String, Widget Function(BuildContext)> routes =
      remoteConfigRoutes;
}
