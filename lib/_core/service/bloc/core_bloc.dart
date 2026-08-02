import 'package:dart_client/_core/service/bloc/core_bloc_event.dart';
import 'package:dart_client/_core/service/bloc/core_bloc_state.dart';
import 'package:dart_client/overlay/enum/overlay_enum.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

const CoreBlocState _initState = CoreBlocState(
  isDarkMode: true,
  showOverlay: false,
  overlayType: CoreOverlayType.maintenance,
);

class CoreBloc extends Bloc<CoreBlocEvent, CoreBlocState> {
  CoreBloc() : super(_initState) {
    on<SetDarkMode>(_setDarkMode);
    on<ShowOverlay>(_showOverlay);
  }

  void _setDarkMode(SetDarkMode event, Emitter<CoreBlocState> emit) {
    emit(state.copyWith(isDarkMode: event.isDarkMode));
  }

  void _showOverlay(ShowOverlay event, Emitter<CoreBlocState> emit) {
    emit(
      state.copyWith(
        showOverlay: event.showOverlay,
        overlayType: event.overlayType,
      ),
    );
  }
}
