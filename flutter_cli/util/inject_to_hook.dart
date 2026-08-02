import 'dart:io';

Future<void> injectToHook(String filePath, String hook, String line) async {
  final file = File(filePath);

  if (!await file.exists()) {
    throw Exception('File not found: $filePath');
  }

  final content = await file.readAsString();

  await file.writeAsString(content.replaceAll(hook, '$hook\n$line'));
}
