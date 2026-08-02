import 'package:dart_client/_core/model/remote_config_data.dart';

class RemoteConfigBlocState {
  const RemoteConfigBlocState({this.originalData, this.displayedData});
  final RemoteConfigData? originalData;
  final RemoteConfigData? displayedData;

  RemoteConfigBlocState copyWith({
    RemoteConfigData? originalData,
    RemoteConfigData? displayedData,
  }) {
    return RemoteConfigBlocState(
      originalData: originalData ?? this.originalData,
      displayedData: displayedData ?? this.displayedData,
    );
  }
}
