import 'dart:convert';

import 'package:dart_client/_core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/bloc.dart';
import '../bloc/bloc_event.dart';
import '../const/color.dart';
import '../../_core/model/feature_config.dart';
import 'md_confirmation_window.dart';
import 'md_edit_feature_config.dart';
import 'md_show_feature_config.dart';

class MdReadWriteConfig extends StatefulWidget {
  const MdReadWriteConfig({
    required this.featureConfigKey,
    required this.featureConfigData,
    required this.masterListTarget,
    required this.masterListAllow,
    super.key,
  });

  final String featureConfigKey;
  final FeatureConfig featureConfigData;
  final List<String> masterListTarget;
  final List<String> masterListAllow;

  @override
  State<MdReadWriteConfig> createState() => _MdReadWriteConfigState();
}

class _MdReadWriteConfigState extends State<MdReadWriteConfig> {
  bool openEditor = false;

  bool isSaveLoading = false;
  bool showSaveOverlay = false;
  bool? isSaveSuccess;
  Map<String, dynamic> onSavePayload = {};

  bool isDeleteLoading = false;
  bool showDeleteOverlay = false;
  bool? isDeleteSuccess;
  String onDeleteKey = '';

  Widget get readWriteWidget {
    if (openEditor) {
      // MARK: save config
      return MdEditFeatureConfig(
        featureConfigData: widget.featureConfigData,
        featureConfigKey: widget.featureConfigKey,
        masterListAllow: widget.masterListAllow,
        masterListTarget: widget.masterListTarget,
        onCancel: () {
          openEditor = false;
          setState(() {});
        },
        onSave: (value) {
          onSavePayload = value;
          showSaveOverlay = true;
          setState(() {});
        },
      );
    }
    // MARK: delete config
    return MdShowFeatureConfig(
      featureConfigData: widget.featureConfigData,
      featureConfigKey: widget.featureConfigKey,
      masterListAllow: widget.masterListAllow,
      masterListTarget: widget.masterListTarget,
      onEdit: () {
        openEditor = true;
        setState(() {});
      },
      onDelete: (value) {
        onDeleteKey = value;
        showDeleteOverlay = true;
        setState(() {});
      },
    );
  }

  Widget get dynamicConfirmationWindow {
    if (showSaveOverlay) {
      // MARK: save confirmation
      return MdConfirmationWindow(
        isLoading: isSaveLoading,
        isSuccess: isSaveSuccess,
        visible: showSaveOverlay,
        color: kOnTrueColor,
        header: 'Update ${onSavePayload['featureKey']}?',
        initialMessage:
            '${onSavePayload['featureKey']} remote config will be updated\n\nProceed?',
        onClose: () {
          openEditor = false;
          isSaveLoading = false;
          isSaveSuccess = null;
          showSaveOverlay = false;
          setState(() {});
        },
        onNo: () {
          showSaveOverlay = false;
          setState(() {});
        },
        onYes: () async {
          isSaveLoading = true;
          setState(() {});

          try {
            FeatureConfig.fromJson(onSavePayload['featureValue']);

            // if mapping succeeds, proceed with api call
            await Core.service.api.sendRequest(
              url: '${Core.config.basePath}/set-feature-config',
              method: Core.service.api.post,
              body: jsonEncode(onSavePayload),
              onRequestSuccess: (responseJson) {
                isSaveLoading = false;
                isSaveSuccess = true;
              },
              onRequestFail: (responseJson) {
                isSaveLoading = false;
                isSaveSuccess = false;
              },
            );
          } catch (e) {
            isSaveLoading = false;
            isSaveSuccess = false;
          } finally {}

          // call new api data
          if (mounted) {
            context.read<RemoteConfigBloc>().add(GetRvacData());
          }
        },
      );
    }

    // MARK: delete confirmation
    return MdConfirmationWindow(
      isLoading: isDeleteLoading,
      isSuccess: isDeleteSuccess,
      visible: showDeleteOverlay,
      color: kOnFalseColor,
      header: 'Delete $onDeleteKey?',
      initialMessage:
          '$onDeleteKey remote config will be deleted and all configurations associated with it\n\nProceed?',
      onClose: () {
        openEditor = false;
        isDeleteLoading = false;
        isDeleteSuccess = null;
        showDeleteOverlay = false;
        setState(() {});
      },
      onNo: () {
        showDeleteOverlay = false;
        setState(() {});
      },
      onYes: () async {
        isDeleteLoading = true;
        setState(() {});

        Map<String, dynamic> data = {'featureKey': onDeleteKey};

        await Core.service.api.sendRequest(
          url: '${Core.config.basePath}/delete-feature-config',
          method: Core.service.api.post,
          body: jsonEncode(data),
          onRequestSuccess: (responseJson) {
            isDeleteLoading = false;
            isDeleteSuccess = true;
          },
          onRequestFail: (responseJson) {
            isDeleteLoading = false;
            isDeleteSuccess = false;
          },
        );

        // call new api data
        if (mounted) {
          context.read<RemoteConfigBloc>().add(GetRvacData());
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        readWriteWidget,

        // confirmation screen
        Positioned(
          top: 40,
          left: 0,
          right: 0,
          bottom: 0,
          child: dynamicConfirmationWindow,
        ),
      ],
    );
  }
}
