import 'package:dart_client/overlay/enum/overlay_enum.dart';
import 'package:dart_client/overlay/screen/overlay_bypass_detected_screen.dart';
import 'package:dart_client/overlay/screen/overlay_force_update_screen.dart';
import 'package:dart_client/overlay/screen/overlay_maintenance_screen.dart';
import 'package:dart_client/overlay/screen/overlay_no_internet_screen.dart';
import 'package:flutter/material.dart';

class OverlayMainScreen extends StatefulWidget {
  const OverlayMainScreen({required this.overlayType, super.key});

  final CoreOverlayType overlayType;

  @override
  State<OverlayMainScreen> createState() => _OverlayMainScreenState();
}

class _OverlayMainScreenState extends State<OverlayMainScreen> {
  @override
  Widget build(BuildContext context) {
    switch (widget.overlayType) {
      case CoreOverlayType.noInternet:
        return const OverlayNoInternetScreen();
      case CoreOverlayType.maintenance:
        return const OverlayMaintenanceScreen();
      case CoreOverlayType.forceUpdate:
        return const OverlayForceUpdateScreen();
      case CoreOverlayType.bypassDetected:
        return const OverlayBypassDetectedScreen();
    }
  }
}
