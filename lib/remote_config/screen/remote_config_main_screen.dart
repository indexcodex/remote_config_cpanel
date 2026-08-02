import 'package:dart_client/_core/service/bloc/core_bloc.dart';
import 'package:dart_client/_core/service/bloc/core_bloc_event.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/bloc.dart';
import '../bloc/bloc_event.dart';
import '../bloc/bloc_state.dart';
import '../module/md_read_write_config.dart';

import '../module/md_read_write_main.dart';
import '../module/md_search_add_config.dart';

class RemoteConfigMainScreen extends StatefulWidget {
  const RemoteConfigMainScreen({super.key});

  @override
  State<RemoteConfigMainScreen> createState() => _RemoteConfigMainScreenState();
}

class _RemoteConfigMainScreenState extends State<RemoteConfigMainScreen> {
  bool isDarkMode = true;

  @override
  void initState() {
    super.initState();

    context.read<RemoteConfigBloc>().add(GetRvacData());
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RemoteConfigBloc, RemoteConfigBlocState>(
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(
            title: const Text('Remote Config Control Panel'),
            centerTitle: false,
            actions: [
              CupertinoSwitch(
                value: isDarkMode,
                onChanged: (_) {
                  isDarkMode = !isDarkMode;
                  context.read<CoreBloc>().add(SetDarkMode(isDarkMode));
                  setState(() {});
                },
              ),
            ],
          ),
          body: SingleChildScrollView(
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 64),
              color: Colors.white.withAlpha(22),
              child: state.displayedData == null
                  ? const CupertinoActivityIndicator()
                  : Column(
                      children: [
                        MdReadWriteMain(
                          main: state.displayedData!.main,
                          masterList: state.displayedData!.masterList,
                        ),

                        const SizedBox(height: 40),

                        MdSearchAddConfig(
                          onChanged: (value) {
                            context.read<RemoteConfigBloc>().add(
                              SearchRvacData(value),
                            );
                          },
                          onButtonClicked: () {
                            context.read<RemoteConfigBloc>().add(
                              AddNewConfig(),
                            );
                          },
                        ),

                        Column(
                          children: state.displayedData!.config.entries.map((
                            data,
                          ) {
                            return MdReadWriteConfig(
                              featureConfigKey: data.key,
                              featureConfigData: data.value,
                              masterListTarget:
                                  state.displayedData!.masterList.target,
                              masterListAllow:
                                  state.displayedData!.masterList.allow,
                            );
                          }).toList(),
                        ),
                      ],
                    ),
            ),
          ),
        );
      },
    );
  }
}
