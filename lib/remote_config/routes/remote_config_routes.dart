import 'package:flutter/material.dart';

import '../screen/remote_config_main_screen.dart';

Map<String, Widget Function(BuildContext)> remoteConfigRoutes = {
  '/': (context) => const RemoteConfigMainScreen(),
};
