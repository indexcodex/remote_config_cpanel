import 'dart:io';

import '../util/get_user_input.dart';
import '../util/rainbow_echo.dart';

Future<void> flutterBuild() async {
  // version

  final version = getUserInput(prompt: 'Version: ');

  if (!RegExp(r'^\d+\.\d+\.\d+$').hasMatch(version)) {
    RainbowEcho.red('Invalid version format. Please use X.Y.Z (e.g. 1.0.0).');
    return;
  }

  // build #

  final build = getUserInput(prompt: 'Build #: ');

  if (!RegExp(r'^\d+$').hasMatch(build)) {
    RainbowEcho.red('Invalid build number. Please enter a numeric value.');
    return;
  }

  // platform

  final platform = getUserInput(prompt: 'Format [appbundle, ipa]: ');

  if (!['appbundle', 'ipa'].contains(platform)) {
    RainbowEcho.red('Invalid format. Please enter either appbundle or ipa.');
    return;
  }

  // proceed

  final proceed = getUserInput(prompt: '\nProceed with this release? (y/n): ');

  if (proceed != 'y') {
    RainbowEcho.yellow('Release has been cancelled.');
    return;
  }

  // start build

  RainbowEcho.blue('\nInitializing build...');
  RainbowEcho.blue('version: $version');
  RainbowEcho.blue('build: $build');
  RainbowEcho.blue('format: $platform\n');

  // flutter clean

  RainbowEcho.blue('flutter clean');

  var result = await Process.run('flutter', ['clean']);

  if (result.exitCode != 0) {
    stderr.write(result.stderr);
    return;
  }

  // flutter pub get

  RainbowEcho.blue('flutter pub get');

  result = await Process.run('flutter', ['pub', 'get']);

  if (result.exitCode != 0) {
    stderr.write(result.stderr);
    return;
  }

  // debug symbols location

  final String debugInfoDir =
      'build/debug-info_version-${version}_build-$build';

  // flutter build

  RainbowEcho.blue('flutter build\n');

  result = await Process.run('flutter', [
    'build',
    platform,
    '--release',
    '--obfuscate',
    '--build-name=$version',
    '--build-number=$build',
    '--split-debug-info=$debugInfoDir',
  ]);

  stdout.write(result.stdout);

  if (result.exitCode != 0) {
    stderr.write(result.stderr);
    return;
  }

  RainbowEcho.green('\nBuild completed successfully.');
  RainbowEcho.green('Debug symbols located at $debugInfoDir\n');
}
