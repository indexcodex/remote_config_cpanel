import 'package:dart_client/_app/dart_client.dart';
import 'package:dart_client/_core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() async {
  // Wait for the native code to be ready
  // call this script if you need to assign values to variables before firing runApp
  WidgetsFlutterBinding.ensureInitialized();

  // Run function before running the app
  await DartClient.bootstrap();

  // run the app
  runApp(
    MultiBlocProvider(
      providers: Core.service.bloc.providers,
      child: DartClient.materialApp(),
    ),
  );
}
