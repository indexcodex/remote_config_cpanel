import 'dart:io';

Future<void> findAndReplaceRegex(
  String filePath,
  RegExp pattern,
  String Function(Match match) replacer,
) async {
  final file = File(filePath);

  if (!await file.exists()) {
    throw Exception('File not found: $filePath');
  }

  final content = await file.readAsString();

  await file.writeAsString(content.replaceAllMapped(pattern, replacer));
}
