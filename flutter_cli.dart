import 'dart:io';

import 'flutter_cli/module/change_app_name.dart';
import 'flutter_cli/module/create_new_feature.dart';
import 'flutter_cli/module/debug_template.dart';
import 'flutter_cli/module/flutter_build.dart';
import 'flutter_cli/util/rainbow_echo.dart';

void main() async {
  stdout
    ..writeln('Welcome to Shelf-CLI! Please select a command to run')
    ..writeln('(1) Create new feature')
    ..writeln('(2) Build release')
    ..writeln('(3) Change app name')
    ..writeln('(4) Debug new feature template')
    ..write('Run command number: ');

  final option = stdin.readLineSync()?.trim();

  switch (option) {
    case '1':
      await createNewFeature();
      break;

    case '2':
      await flutterBuild();
      break;

    case '3':
      await changeAppName();
      break;

    case '4':
      await debugTemplate();
      break;

    default:
      RainbowEcho.red('Selected option is invalid, please try again');
  }
}
