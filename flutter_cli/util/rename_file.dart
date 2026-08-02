import 'dart:io';

Future<void> renameFile(String source, String target) async {
  final file = File(source);

  if (!await file.exists()) {
    throw Exception('File not found: $source');
  }

  if (await File(target).exists()) {
    throw Exception('Target already exists: $target');
  }

  await file.rename(target);
}
