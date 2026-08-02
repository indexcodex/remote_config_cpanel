import 'dart:io';

// --------------------
// USAGE
// --------------------
// Console.green('Feature created successfully.');
// Console.red('Feature already exists.');
// Console.yellow('This action cannot be undone.');
// Console.blue('Initializing build...');

class RainbowEcho {
  static const _reset = '\x1B[0m';

  static void black(Object? message) =>
      stdout.writeln('\x1B[30m$message$_reset');

  static void red(Object? message) => stdout.writeln('\x1B[31m$message$_reset');

  static void green(Object? message) =>
      stdout.writeln('\x1B[32m$message$_reset');

  static void yellow(Object? message) =>
      stdout.writeln('\x1B[33m$message$_reset');

  static void blue(Object? message) =>
      stdout.writeln('\x1B[34m$message$_reset');

  static void magenta(Object? message) =>
      stdout.writeln('\x1B[35m$message$_reset');

  static void cyan(Object? message) =>
      stdout.writeln('\x1B[36m$message$_reset');

  static void white(Object? message) =>
      stdout.writeln('\x1B[37m$message$_reset');
}
