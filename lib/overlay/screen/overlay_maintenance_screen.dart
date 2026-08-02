import 'package:dart_client/_core/core.dart';
import 'package:flutter/material.dart';

class OverlayMaintenanceScreen extends StatefulWidget {
  const OverlayMaintenanceScreen({super.key});

  @override
  State<OverlayMaintenanceScreen> createState() =>
      _OverlayMaintenanceScreenState();
}

class _OverlayMaintenanceScreenState extends State<OverlayMaintenanceScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox(
        width: double.infinity,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.mail_lock_outlined, size: 64),
            const Divider(height: 32),
            const FittedBox(
              child: Text(
                'Overlay Maintenance Screen',
                style: TextStyle(fontSize: 24),
              ),
            ),
            const FittedBox(
              child: Text('accessible via overlay_maintenance_screen.dart'),
            ),
            const Divider(height: 32),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                'Displayed when the application or backend services are temporarily unavailable due to scheduled or emergency maintenance. Informs the user that services will resume shortly.',
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 16),
            FilledButton.tonal(
              child: const Text('Close Overlay'),
              onPressed: () {
                Core.util.overlay.closeOverlay(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}
