import 'package:dart_client/_core/core.dart';
import 'package:flutter/material.dart';

class TestSubScreen extends StatefulWidget {
  const TestSubScreen({super.key});

  @override
  State<TestSubScreen> createState() => _TestSubScreenState();
}

class _TestSubScreenState extends State<TestSubScreen> {
  late Map<String, dynamic> args;
  late String status;

  MaterialColor get textColor {
    if (status == 'failed') {
      return Colors.red;
    }
    return Colors.green;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    args = Core.util.nav.args(context);
    status = args['status'] as String;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(title: const Text('Test Sub Screen'), centerTitle: false),
      body: SizedBox(
        width: double.infinity,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.data_object, size: 64, color: textColor),
            Text(status, style: TextStyle(color: textColor)),
            const Divider(height: 32),
            const Text('Test Sub Screen', style: TextStyle(fontSize: 24)),
            const Text('accessible via test_sub_screen.dart'),
            const Divider(height: 32),
            const Padding(
              padding: EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: Text(
                'access data from navigator arguments using Core.util.nav.args(context) inside didChangeDependencies',
                textAlign: TextAlign.center,
              ),
            ),
            FilledButton.tonal(
              onPressed: () => Navigator.pop(context),
              child: const Text('Close Screen'),
            ),
          ],
        ),
      ),
    );
  }
}
