import 'package:dart_client/overlay/enum/overlay_enum.dart';

class CoreBlocState {
  const CoreBlocState({
    required this.isDarkMode,
    required this.showOverlay,
    required this.overlayType,
  });
  final bool isDarkMode;
  final bool showOverlay;
  final CoreOverlayType overlayType;

  CoreBlocState copyWith({
    bool? isDarkMode,
    bool? showOverlay,
    CoreOverlayType? overlayType,
  }) {
    return CoreBlocState(
      isDarkMode: isDarkMode ?? this.isDarkMode,
      showOverlay: showOverlay ?? this.showOverlay,
      overlayType: overlayType ?? this.overlayType,
    );
  }
}
