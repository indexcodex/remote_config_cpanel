import 'package:dart_client/overlay/enum/overlay_enum.dart';

abstract class CoreBlocEvent {}

class SetDarkMode extends CoreBlocEvent {
  SetDarkMode(this.isDarkMode);
  final bool isDarkMode;
}

class ShowOverlay extends CoreBlocEvent {
  ShowOverlay(
    this.showOverlay, {
    this.overlayType = CoreOverlayType.maintenance,
  });
  final bool showOverlay;
  final CoreOverlayType overlayType;
}
