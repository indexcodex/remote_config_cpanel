// ignore_for_file: avoid_redundant_argument_values

import 'package:dart_client/_core/service/bloc/core_bloc.dart';
import 'package:dart_client/_core/service/bloc/core_bloc_event.dart';
import 'package:dart_client/overlay/enum/overlay_enum.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class OverlayUtil {
  void openNoInternetOverlay(BuildContext context) {
    BlocProvider.of<CoreBloc>(
      context,
    ).add(ShowOverlay(true, overlayType: CoreOverlayType.noInternet));
  }

  void openMaintenanceOverlay(BuildContext context) {
    BlocProvider.of<CoreBloc>(
      context,
    ).add(ShowOverlay(true, overlayType: CoreOverlayType.maintenance));
  }

  void openForceUpdateOverlay(BuildContext context) {
    BlocProvider.of<CoreBloc>(
      context,
    ).add(ShowOverlay(true, overlayType: CoreOverlayType.forceUpdate));
  }

  void openBypassDetectedOverlay(BuildContext context) {
    BlocProvider.of<CoreBloc>(
      context,
    ).add(ShowOverlay(true, overlayType: CoreOverlayType.bypassDetected));
  }

  void closeOverlay(BuildContext context) {
    BlocProvider.of<CoreBloc>(context).add(ShowOverlay(false));
  }
}
