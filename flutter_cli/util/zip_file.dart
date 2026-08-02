import 'dart:io';

import 'package:archive/archive_io.dart';

Future<void> zipFile(String directory, String zipPath) async {
  final encoder = ZipFileEncoder()..create(zipPath);

  await encoder.addDirectory(Directory(directory));

  await encoder.close();
}
