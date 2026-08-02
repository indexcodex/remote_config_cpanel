import 'dart:convert';

import 'package:dart_client/_core/core.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../_core/model/feature_config.dart';
import '../../_core/model/remote_config_data.dart';
import 'bloc_event.dart';
import 'bloc_state.dart';

const RemoteConfigBlocState _initState = RemoteConfigBlocState();

/// Talon One Bloc
class RemoteConfigBloc
    extends Bloc<RemoteConfigBlocEvent, RemoteConfigBlocState> {
  RemoteConfigBloc() : super(_initState) {
    on<GetRvacData>(_getRvacData);
    on<SearchRvacData>(_searchRvacData);
    on<AddNewConfig>(_addNewConfig);
  }

  void _addNewConfig(AddNewConfig event, Emitter<RemoteConfigBlocState> emit) {
    if (state.displayedData == null) return;

    final newData = state.displayedData!.addConfig(
      '_new_config',
      FeatureConfig.fromJson({
        "allow": [],
        "target": [],
        "override": null,
        "onConditionTrue": {
          "enabled": false,
          "visible": false,
          "payload": {
            "string": null,
            "boolean": null,
            "integer": null,
            "decimal": null,
            "list": null,
            "map": null,
          },
        },
        "onConditionFalse": {
          "enabled": false,
          "visible": false,
          "payload": {
            "string": null,
            "boolean": null,
            "integer": null,
            "decimal": null,
            "list": null,
            "map": null,
          },
        },
      }),
    );

    emit(state.copyWith(originalData: newData, displayedData: newData));
  }

  void _searchRvacData(
    SearchRvacData event,
    Emitter<RemoteConfigBlocState> emit,
  ) {
    emit(
      state.copyWith(
        displayedData: event.keyword.isEmpty
            ? state.originalData
            : state.originalData?.searchConfig(event.keyword),
      ),
    );
  }

  Future<void> _getRvacData(
    GetRvacData event,
    Emitter<RemoteConfigBlocState> emit,
  ) async {
    await Core.service.api.sendRequest(
      url: '${Core.config.basePath}/remote-config',
      onRequestSuccess: (responseJson) {
        final rvacData = RemoteConfigData.fromJson(jsonDecode(responseJson));
        emit(state.copyWith(originalData: rvacData, displayedData: rvacData));
      },
      onRequestFail: (responseJson) {
        emit(state.copyWith());
      },
    );
  }
}
