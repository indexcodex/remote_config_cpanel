import 'package:dart_client/_core/core.dart';
import 'package:dart_client/_core/service/bloc/core_bloc.dart';
import 'package:dart_client/_core/service/bloc/core_bloc_event.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class WelcomeMainScreen extends StatefulWidget {
  const WelcomeMainScreen({super.key});

  @override
  State<WelcomeMainScreen> createState() => _WelcomeMainScreenState();
}

class _WelcomeMainScreenState extends State<WelcomeMainScreen> {
  bool isDarkMode = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text('Welcome Main Screen'),
        centerTitle: false,
        actions: [
          Switch.adaptive(
            value: isDarkMode,
            onChanged: (_) {
              isDarkMode = !isDarkMode;
              BlocProvider.of<CoreBloc>(context).add(SetDarkMode(isDarkMode));
              setState(() {});
            },
          ),
        ],
      ),
      body: SizedBox(
        width: double.infinity,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Core.widget.appLogo(),
            const Divider(height: 32),
            const Text('Welcome Main Screen', style: TextStyle(fontSize: 24)),
            const Text('accessible via welcome_main_screen.dart'),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 16,
              children: [
                IconButton.filledTonal(
                  icon: const Icon(Icons.settings_input_antenna_outlined),
                  onPressed: () {
                    Core.util.overlay.openNoInternetOverlay(context);
                  },
                ),
                IconButton.filledTonal(
                  icon: const Icon(Icons.mail_lock_outlined),
                  onPressed: () {
                    Core.util.overlay.openMaintenanceOverlay(context);
                  },
                ),
                IconButton.filledTonal(
                  icon: const Icon(Icons.update),
                  onPressed: () {
                    Core.util.overlay.openForceUpdateOverlay(context);
                  },
                ),
                IconButton.filledTonal(
                  icon: const Icon(Icons.bug_report_outlined),
                  onPressed: () {
                    Core.util.overlay.openBypassDetectedOverlay(context);
                  },
                ),
                IconButton.filledTonal(
                  icon: const Icon(Icons.api),
                  onPressed: () {
                    Navigator.pushNamed(context, '/test_main_screen');
                  },
                ),
              ],
            ),
            const Divider(height: 32),
            Text('Light', style: Core.theme.poppins.light),
            Text('Regular', style: Core.theme.poppins.regular),
            Text('Medium', style: Core.theme.poppins.medium),
            Text('Semibold', style: Core.theme.poppins.semibold),
            Text('Bold', style: Core.theme.poppins.bold),
          ],
        ),
      ),
    );
  }
}
