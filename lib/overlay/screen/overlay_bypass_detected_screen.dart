import 'package:dart_client/_core/core.dart';
import 'package:flutter/material.dart';

class OverlayBypassDetectedScreen extends StatefulWidget {
  const OverlayBypassDetectedScreen({super.key});

  @override
  State<OverlayBypassDetectedScreen> createState() =>
      _OverlayBypassDetectedScreenState();
}

class _OverlayBypassDetectedScreenState
    extends State<OverlayBypassDetectedScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox(
        width: double.infinity,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.bug_report_outlined, size: 64),
            const Divider(height: 32),
            const FittedBox(
              child: Text(
                'Overlay Bypass Detected Screen',
                style: TextStyle(fontSize: 24),
              ),
            ),
            const FittedBox(
              child: Text('accessible via overlay_bypass_detected_screen.dart'),
            ),
            const Divider(height: 32),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                'Displayed when the application detects a compromised or insecure device, such as a rooted, jailbroken, or tampered environment. Access is restricted to protect user data and application security.',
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
