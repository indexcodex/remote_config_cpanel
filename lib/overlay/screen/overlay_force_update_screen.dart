import 'package:dart_client/_core/core.dart';
import 'package:flutter/material.dart';

class OverlayForceUpdateScreen extends StatefulWidget {
  const OverlayForceUpdateScreen({super.key});

  @override
  State<OverlayForceUpdateScreen> createState() =>
      _OverlayForceUpdateScreenState();
}

class _OverlayForceUpdateScreenState extends State<OverlayForceUpdateScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox(
        width: double.infinity,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.update, size: 64),
            const Divider(height: 32),
            const FittedBox(
              child: Text(
                'Overlay Force Update Screen',
                style: TextStyle(fontSize: 24),
              ),
            ),
            const FittedBox(
              child: Text('accessible via overlay_force_update_screen.dart'),
            ),
            const Divider(height: 32),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                'Displayed when the current app version is no longer supported. Prevents further use of the application until the user updates to the latest version available in the app store.',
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
