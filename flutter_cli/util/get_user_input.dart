import 'dart:io';

import 'rainbow_echo.dart';

// ----------
// USAGE
// ----------
//
// final featureName = getUserInput(
//   prompt: 'Enter feature name',
//   onInputEmpty: 'Feature name is required.',
// );
//
// final apiUrl = getUserInput(
//   prompt: 'Enter API URL',
//   onInputEmpty: 'API URL is required.',
// );
//
String getUserInput({
  String prompt = 'Please enter an input',
  String onInputEmpty = 'Input cannot be empty.',
}) {
  stdout.write('$prompt: ');

  final input = stdin.readLineSync()?.trim() ?? '';

  if (input.isEmpty) {
    RainbowEcho.red(onInputEmpty);
    exit(1);
  }

  return input;
}
