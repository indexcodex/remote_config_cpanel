import 'package:dart_client/_core/core.dart';
import 'package:flutter/material.dart';

class OverlayNoInternetScreen extends StatefulWidget {
  const OverlayNoInternetScreen({super.key});

  @override
  State<OverlayNoInternetScreen> createState() =>
      _OverlayNoInternetScreenState();
}

class _OverlayNoInternetScreenState extends State<OverlayNoInternetScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox(
        width: double.infinity,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.settings_input_antenna_outlined, size: 64),
            const Divider(height: 32),
            const FittedBox(
              child: Text(
                'Overlay No Internet Screen',
                style: TextStyle(fontSize: 24),
              ),
            ),
            const FittedBox(
              child: Text('accessible via overlay_no_internet_screen.dart'),
            ),
            const Divider(height: 32),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                'Displayed when the device has no active internet connection. Informs the user that network access is required and provides an option to retry once connectivity is restored.',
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
