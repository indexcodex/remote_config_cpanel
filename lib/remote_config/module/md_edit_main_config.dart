import 'dart:convert';

import 'package:flutter/material.dart';

import '../const/color.dart';
import '../const/dataset.dart';
import '../const/validator.dart';
import '../../_core/model/master_list.dart';
import '../../_core/model/version_condition.dart';
import '../widget/cp_button.dart';
import '../widget/cp_text_dropdown.dart';
import '../widget/cp_textfield.dart';

class MdEditMainConfig extends StatefulWidget {
  const MdEditMainConfig({
    required this.main,
    required this.onSave,
    required this.masterList,
    this.onCancel,
    super.key,
  });

  final VersionCondition main;
  final MasterList masterList;
  final VoidCallback? onCancel;
  final void Function(Map<String, dynamic> mainData) onSave;

  @override
  State<MdEditMainConfig> createState() => _MdEditMainConfigState();
}

class _MdEditMainConfigState extends State<MdEditMainConfig> {
  final formKey = GlobalKey<FormState>();
  bool get validationSuccess => formKey.currentState?.validate() ?? true;

  // bool showSaveOverlay = false;

  String mainVersion = '';
  String mainCondition = '';
  List<String> mainTargetOs = [];
  List<String> mainAllowList = [];

  VersionCondition get main {
    return widget.main;
  }

  MasterList get masterList {
    return widget.masterList;
  }

  @override
  void initState() {
    super.initState();

    mainTargetOs = List<String>.from(masterList.target);
    mainAllowList = List<String>.from(masterList.allow);
    mainVersion = main.version;
    mainCondition = main.condition;

    // fetch API data here and assign the payload
  }

  @override
  Widget build(BuildContext context) {
    // MARK: main version
    return Stack(
      children: [
        Form(
          key: formKey,
          onChanged: () {
            setState(() {});
          },
          autovalidateMode: AutovalidateMode.onUserInteraction,
          child: Container(
            alignment: Alignment.center,
            constraints: const BoxConstraints(maxWidth: 1050),
            height: 250,
            decoration: BoxDecoration(border: Border.all(color: kOnTrueColor)),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // header
                Container(
                  width: double.infinity,
                  color: kOnTrueColor,
                  padding: const EdgeInsets.symmetric(
                    vertical: 4,
                    horizontal: 8,
                  ),
                  child: const Text('Main Config'),
                ),

                // main config
                Container(
                  width: 350,
                  margin: const EdgeInsets.only(top: 8),
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CPTextField(
                        initialValue: main.version,
                        label: 'Version',
                        hintText: '1.0.0',
                        labelWidth: 100,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'validation error';
                          }
                          if (!kVersionRegex.hasMatch(value)) {
                            return 'validation error';
                          }
                          return null;
                        },
                        onChanged: (value) {
                          mainVersion = value;
                        },
                      ),

                      CPTextDropDown(
                        margin: const EdgeInsets.only(top: 16),
                        initialValue: main.condition,
                        label: 'Condition',
                        labelWidth: 100,
                        dropdownOptions: kConfigConditions,
                        onChanged: (value) {
                          mainCondition = value;
                        },
                      ),

                      CPTextField(
                        initialValue: jsonEncode(masterList.target),
                        margin: const EdgeInsets.only(top: 16),
                        labelWidth: 100,
                        label: 'Target OS',
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return null;
                          }
                          try {
                            jsonDecode(value);
                            return null;
                          } catch (e) {
                            return 'validation error';
                          }
                        },
                        onChanged: (data) {
                          try {
                            final decodedList = jsonDecode(data);
                            mainTargetOs = List<String>.from(decodedList);
                          } catch (_) {}
                        },
                      ),

                      CPTextField(
                        initialValue: jsonEncode(masterList.allow),
                        margin: const EdgeInsets.only(top: 16),
                        labelWidth: 100,
                        label: 'Allow List',
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return null;
                          }
                          try {
                            jsonDecode(value);
                            return null;
                          } catch (e) {
                            return 'validation error';
                          }
                        },
                        onChanged: (data) {
                          try {
                            final decodedList = jsonDecode(data);
                            mainAllowList = List<String>.from(decodedList);
                          } catch (_) {}
                        },
                      ),
                    ],
                  ),
                ),
                // save button
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    CpButton(label: 'cancel', onTap: widget.onCancel),
                    CpButton(
                      label: 'save',
                      margin: const EdgeInsets.all(8),
                      color: validationSuccess ? kOnTrueColor : kOnFalseColor,
                      onTap: () {
                        if (!(formKey.currentState?.validate() ?? false)) {
                          return;
                        }
                        final mainData = {
                          'main': {
                            'version': mainVersion,
                            'condition': mainCondition,
                          },
                          'masterList': {
                            'target': mainTargetOs,
                            'allow': mainAllowList,
                          },
                        };
                        widget.onSave.call(mainData);
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
