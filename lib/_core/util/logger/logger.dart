// ignore_for_file: avoid_print

import 'package:dart_client/_core/core.dart';
import 'package:dart_client/_core/enum/dart_client_env.dart';
import 'package:flutter/foundation.dart';

class DartClientLogger {
  // returns true if env is not prod
  bool get _allowPrint => Core.config.env != DartClientEnv.prod;

  void devPrint(String value) {
    // print value if env is not prod
    if (_allowPrint) {
      debugPrint(value);
    }
  }

  void devPrintList(List<String> values) {
    // print value if env is not prod
    if (_allowPrint) {
      for (final value in values) {
        debugPrint(value);
      }
    }
  }
}
