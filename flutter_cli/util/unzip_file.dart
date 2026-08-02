import 'package:archive/archive_io.dart';

Future<void> unzipFile(String archivePath, String destination) async {
  final input = InputFileStream(archivePath);

  final archive = ZipDecoder().decodeStream(input);

  await extractArchiveToDisk(archive, destination);
}
