import 'dart:ui';

import 'package:dart_client/_app/routes/dart_app_routes.dart';
import 'package:dart_client/_core/core.dart';
import 'package:dart_client/_core/service/bloc/core_bloc.dart';
import 'package:dart_client/_core/service/bloc/core_bloc_state.dart';
import 'package:dart_client/overlay/enum/overlay_enum.dart';
import 'package:dart_client/overlay/screen/overlay_main_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DartApp extends StatefulWidget {
  const DartApp({super.key});

  @override
  State<DartApp> createState() => _DartAppState();
}

class _DartAppState extends State<DartApp> {
  Widget showOverlay(bool showOverlay, CoreOverlayType overlayType) {
    if (showOverlay) {
      return OverlayMainScreen(overlayType: overlayType);
    }
    return const SizedBox.shrink();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CoreBloc, CoreBlocState>(
      builder: (context, state) {
        return MaterialApp(
          scrollBehavior: _TouchDragScrolling(),
          theme: state.isDarkMode
              ? Core.theme.poppins.darkMode
              : Core.theme.poppins.lightMode,
          debugShowCheckedModeBanner: false,
          routes: DartAppRoutes.routes,
          builder: (context, child) {
            return Stack(
              children: [
                child!,
                showOverlay(state.showOverlay, state.overlayType),
              ],
            );
          },
        );
      },
    );
  }
}

/// enable touch drag gesture in flutter web
class _TouchDragScrolling extends MaterialScrollBehavior {
  @override
  Set<PointerDeviceKind> get dragDevices => {
    PointerDeviceKind.touch,
    PointerDeviceKind.mouse,
    PointerDeviceKind.trackpad,
    PointerDeviceKind.stylus,
  };
}
