import 'dart:io';

Future<void> findAndReplace(
  String filePath,
  String find,
  String replace,
) async {
  final file = File(filePath);

  if (!await file.exists()) {
    throw Exception('File not found: $filePath');
  }

  final content = await file.readAsString();

  await file.writeAsString(content.replaceAll(find, replace));
}
