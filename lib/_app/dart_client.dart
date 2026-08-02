import 'dart:async';

import 'package:dart_client/_app/materialapp/dart_app.dart';
import 'package:dart_client/_app/bootstrap/dart_app_bootstrap.dart';
import 'package:flutter/material.dart';

class DartClient {
  /// prepares what the app needs before running
  static FutureOr<void> bootstrap() async {
    await DartAppBootstrap.init();
  }

  /// the material app that will run the app itself
  static Widget materialApp() {
    return const DartApp();
  }
}
