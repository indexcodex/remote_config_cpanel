import 'dart:io';

Future<bool> existsInFile(String filePath, String search) async {
  final file = File(filePath);

  if (!await file.exists()) {
    return false;
  }

  final contents = await file.readAsString();
  return contents.contains(search);
}
