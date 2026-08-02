import 'dart:convert';

import 'package:dart_client/_core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/bloc.dart';
import '../bloc/bloc_event.dart';
import '../const/color.dart';
import '../../_core/model/master_list.dart';
import '../../_core/model/version_condition.dart';
import 'md_confirmation_window.dart';
import 'md_edit_main_config.dart';
import 'md_show_main_config.dart';

class MdReadWriteMain extends StatefulWidget {
  const MdReadWriteMain({
    required this.main,
    required this.masterList,
    super.key,
  });

  final VersionCondition main;
  final MasterList masterList;

  @override
  State<MdReadWriteMain> createState() => _MdReadWriteMainState();
}

class _MdReadWriteMainState extends State<MdReadWriteMain> {
  bool openEditor = false;
  bool isLoading = false;
  bool showOverlay = false;
  bool? isSuccess;
  Map<String, dynamic> onSavePayload = {};
  RemoteConfigBloc? remoteConfigBloc;

  Widget get readWriteWidget {
    if (openEditor) {
      return MdEditMainConfig(
        main: widget.main,
        masterList: widget.masterList,
        onCancel: () {
          openEditor = false;
          setState(() {});
        },
        onSave: (value) {
          onSavePayload = value;
          showOverlay = true;
          setState(() {});
        },
      );
    }
    return MdShowMainConfig(
      main: widget.main,
      masterList: widget.masterList,
      onEdit: () {
        openEditor = true;
        setState(() {});
      },
    );
  }

  @override
  void initState() {
    super.initState();
    remoteConfigBloc = context.read<RemoteConfigBloc>();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        readWriteWidget,

        // confirmation screen
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          bottom: 0,
          child: MdConfirmationWindow(
            isLoading: isLoading,
            isSuccess: isSuccess,
            visible: showOverlay,
            color: kOnTrueColor,
            header: 'Update Main Config?',
            initialMessage:
                'Main config defines how the features behave in your app\n\nProceed?',
            onClose: () {
              openEditor = false;
              isLoading = false;
              isSuccess = null;
              showOverlay = false;
              setState(() {});
            },
            onNo: () {
              showOverlay = false;
              setState(() {});
            },
            onYes: () async {
              isLoading = true;
              setState(() {});

              try {
                // check data format validity
                VersionCondition.fromJson(onSavePayload['main']);
                MasterList.fromJson(onSavePayload['masterList']);

                // if mapping succeeds, proceed with api call
                await Core.service.api.sendRequest(
                  url: '${Core.config.basePath}/set-main-config',
                  method: Core.service.api.post,
                  body: jsonEncode(onSavePayload),
                  onRequestSuccess: (responseJson) {
                    isLoading = false;
                    isSuccess = true;
                  },
                  onRequestFail: (responseJson) {
                    isLoading = false;
                    isSuccess = false;
                  },
                );
              } catch (e) {
                // if mapping fails, trigger error
                isLoading = false;
                isSuccess = false;
              }

              // call new api data
              remoteConfigBloc?.add(GetRvacData());
            },
          ),
        ),
      ],
    );
  }
}
