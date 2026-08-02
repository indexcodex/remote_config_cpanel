import 'dart:convert';

import 'package:dart_client/remote_config/const/color.dart';
import 'package:flutter/material.dart';

import '../const/dataset.dart';
import '../const/validator.dart';
import '../../_core/model/condition_data.dart';
import '../../_core/model/feature_config.dart';
import '../widget/cp_bool_dropdown.dart';
import '../widget/cp_button.dart';
import '../widget/cp_checkbox.dart';
import '../widget/cp_text_dropdown.dart';
import '../widget/cp_textfield.dart';

class MdEditFeatureConfig extends StatefulWidget {
  const MdEditFeatureConfig({
    required this.featureConfigKey,
    required this.featureConfigData,
    required this.onSave,
    required this.masterListTarget,
    required this.masterListAllow,
    this.onCancel,
    super.key,
  });

  final void Function(Map<String, dynamic> featureConfig) onSave;
  final VoidCallback? onCancel;
  final String featureConfigKey;
  final FeatureConfig featureConfigData;
  final List<String> masterListTarget;
  final List<String> masterListAllow;

  @override
  State<MdEditFeatureConfig> createState() => _MdEditFeatureConfigState();
}

class _MdEditFeatureConfigState extends State<MdEditFeatureConfig> {
  String get remoteKey {
    return widget.featureConfigKey;
  }

  FeatureConfig get remoteData {
    return widget.featureConfigData;
  }

  // bool showSaveOverlay = false;

  final formKey = GlobalKey<FormState>();
  bool get validationSuccess => formKey.currentState?.validate() ?? true;

  bool hasOverride = false;

  // config target variables
  String featureKey = '';
  String? overrideVersion;
  String? overrideCondition;
  List<String> targetOs = [];
  List<String> allowList = [];

  // on condition false variables
  bool? onFalseEnabled;
  bool? onFalseVisible;
  String? onFalseString;
  bool? onFalseBool;
  int? onFalseInt;
  double? onFalseDecimal;
  List? onFalseList;
  Map<String, dynamic>? onFalseMap;

  // on condition true variables
  bool? onTrueEnabled;
  bool? onTrueVisible;
  String? onTrueString;
  bool? onTrueBool;
  int? onTrueInt;
  double? onTrueDecimal;
  List? onTrueList;
  Map<String, dynamic>? onTrueMap;

  /// tag a list data as checked or unchecked by comparing
  /// the master list with the feature config list
  ///
  /// [configList] the API config data
  /// [masterList] the API data outlining the complete items in the list
  /// [destinationList] the local variable to receive the data
  Widget compareTargets({
    List<String> configList = const [],
    List<String> masterList = const [],
    List<String> destinationList = const [],
  }) {
    return Wrap(
      runSpacing: 8,
      // loop through masterList data
      children: List.generate(masterList.length, (int i) {
        // check if masterList exists in configList
        if (configList.contains(masterList[i].toLowerCase())) {
          // if exists, return a checkmark
          return CPCheckbox(
            checked: true,
            label: masterList[i],
            margin: const EdgeInsets.only(right: 8),
            onChanged: (isChecked) {
              if (isChecked) {
                destinationList.add(masterList[i].toLowerCase());
              } else {
                destinationList.remove(masterList[i].toLowerCase());
              }
            },
          );
        }
        // else, return a cross
        return CPCheckbox(
          label: masterList[i],
          margin: const EdgeInsets.only(right: 8),
          onChanged: (isChecked) {
            if (isChecked) {
              destinationList.add(masterList[i].toLowerCase());
            } else {
              destinationList.remove(masterList[i].toLowerCase());
            }
          },
        );
      }),
    );
  }

  Widget onCondition(bool isTrue) {
    // cData: conditional data
    ConditionData cData = isTrue
        ? remoteData.onConditionTrue
        : remoteData.onConditionFalse;

    Color cColor = isTrue ? kOnTrueColor : kOnFalseColor;

    String sectionHeader = isTrue ? 'On Condition True' : 'On Condition False';

    return Container(
      width: 350,
      height: 350,
      decoration: BoxDecoration(border: Border.all(color: cColor)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                color: cColor,
                padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
                child: Text(sectionHeader),
              ),
              const SizedBox(width: 8),
              CPCheckbox(
                checked: cData.enabled,
                label: 'Enabled',
                onChanged: (isChecked) {
                  // on condition true
                  if (isTrue) {
                    onTrueEnabled = isChecked;
                  }
                  // on condition false
                  if (!isTrue) {
                    onFalseEnabled = isChecked;
                  }
                },
              ),
              const SizedBox(width: 8),
              CPCheckbox(
                checked: cData.visible,
                label: 'Visible',
                onChanged: (isChecked) {
                  // on condition true
                  if (isTrue) {
                    onTrueVisible = isChecked;
                  }
                  // on condition false
                  if (!isTrue) {
                    onFalseVisible = isChecked;
                  }
                },
              ),
            ],
          ),
          Container(
            padding: const EdgeInsets.only(left: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CPTextField(
                  initialValue: initialValueHandler(cData.payload?.string),
                  margin: const EdgeInsets.only(top: 16),
                  labelWidth: 100,
                  label: 'String',
                  onChanged: (data) {
                    if (data.isEmpty && isTrue) {
                      onTrueString = null;
                    }
                    if (data.isEmpty && !isTrue) {
                      onFalseString = null;
                    }
                    if (data.isNotEmpty && isTrue) {
                      onTrueString = data;
                    }
                    if (data.isNotEmpty && !isTrue) {
                      onFalseString = data;
                    }
                  },
                ),
                CPBoolDropDown(
                  initialValue: cData.payload?.boolean,
                  margin: const EdgeInsets.only(top: 16),
                  labelWidth: 100,
                  label: 'Boolean',
                  onChanged: (data) {
                    if (isTrue) {
                      onTrueBool = data;
                    } else {
                      onFalseBool = data;
                    }
                  },
                ),
                CPTextField(
                  initialValue: initialValueHandler(cData.payload?.integer),
                  margin: const EdgeInsets.only(top: 16),
                  labelWidth: 100,
                  label: 'Integer',
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return null;
                    }
                    try {
                      int.parse(value);
                      return null;
                    } catch (e) {
                      return 'validation error';
                    }
                  },
                  onChanged: (data) {
                    if (data.isEmpty && isTrue) {
                      onTrueInt = null;
                    }
                    if (data.isEmpty && !isTrue) {
                      onFalseInt = null;
                    }
                    try {
                      if (data.isNotEmpty && isTrue) {
                        onTrueInt = int.parse(data);
                      }
                      if (data.isNotEmpty && !isTrue) {
                        onFalseInt = int.parse(data);
                      }
                    } catch (_) {}
                  },
                ),
                CPTextField(
                  initialValue: initialValueHandler(cData.payload?.decimal),
                  margin: const EdgeInsets.only(top: 16),
                  labelWidth: 100,
                  label: 'Decimal',
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return null;
                    }
                    if (!kDecimalRegex.hasMatch(value)) {
                      return 'validation error';
                    }
                    try {
                      double.parse(value);
                      return null;
                    } catch (e) {
                      return 'validation error';
                    }
                  },
                  onChanged: (data) {
                    if (data.isEmpty && isTrue) {
                      onTrueDecimal = null;
                    }
                    if (data.isEmpty && !isTrue) {
                      onFalseDecimal = null;
                    }
                    try {
                      if (data.isNotEmpty && isTrue) {
                        onTrueDecimal = double.parse(data);
                      }
                      if (data.isNotEmpty && !isTrue) {
                        onFalseDecimal = double.parse(data);
                      }
                    } catch (_) {}
                  },
                ),
                CPTextField(
                  initialValue: initialValueHandler(cData.payload?.list),
                  margin: const EdgeInsets.only(top: 16),
                  labelWidth: 100,
                  label: 'List',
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
                    if (data.isEmpty && isTrue) {
                      onTrueList = null;
                    }
                    if (data.isEmpty && !isTrue) {
                      onFalseList = null;
                    }
                    try {
                      final decodedList = jsonDecode(data);
                      if (data.isNotEmpty && isTrue) {
                        onTrueList = List<String>.from(decodedList);
                      }
                      if (data.isNotEmpty && !isTrue) {
                        onFalseList = List<String>.from(decodedList);
                      }
                    } catch (_) {}
                  },
                ),
                CPTextField(
                  initialValue: initialValueHandler(cData.payload?.map),
                  margin: const EdgeInsets.only(top: 16),
                  labelWidth: 100,
                  label: 'Map',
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
                    if (data.isEmpty && isTrue) {
                      onTrueMap = null;
                    }
                    if (data.isEmpty && !isTrue) {
                      onFalseMap = null;
                    }
                    try {
                      final decodedMap = jsonDecode(data);
                      if (data.isNotEmpty && isTrue) {
                        onTrueMap = Map<String, dynamic>.from(decodedMap);
                      }
                      if (data.isNotEmpty && !isTrue) {
                        onFalseMap = Map<String, dynamic>.from(decodedMap);
                      }
                    } catch (_) {}
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String? initialValueHandler(dynamic value) {
    if (value == null) return null;

    // json encode if data is List or Map
    if (value is List<String> || value is Map<String, dynamic>) {
      return jsonEncode(value);
    }

    return value.toString();
  }

  Widget get dynamicIdentifier {
    if (remoteKey == '_new_config') {
      return CPTextField(
        hintText: 'New Config',
        labelWidth: 100,
        label: 'Feature Key',
        onChanged: (data) {
          featureKey = data;
        },
      );
    }
    return Text(remoteKey);
  }

  @override
  void initState() {
    super.initState();
    hasOverride = remoteData.override != null;

    // config target variables
    featureKey = remoteKey;
    overrideVersion = remoteData.override?.version;
    overrideCondition = remoteData.override?.condition;
    targetOs = remoteData.targetOS;
    allowList = remoteData.allowList;

    // on condition false variables
    onFalseEnabled = remoteData.onConditionFalse.enabled;
    onFalseVisible = remoteData.onConditionFalse.visible;
    onFalseString = remoteData.onConditionFalse.payload?.string;
    onFalseBool = remoteData.onConditionFalse.payload?.boolean;
    onFalseInt = remoteData.onConditionFalse.payload?.integer;
    onFalseDecimal = remoteData.onConditionFalse.payload?.decimal;
    onFalseList = remoteData.onConditionFalse.payload?.list;
    onFalseMap = remoteData.onConditionFalse.payload?.map;

    // on condition true variables
    onTrueEnabled = remoteData.onConditionTrue.enabled;
    onTrueVisible = remoteData.onConditionTrue.visible;
    onTrueString = remoteData.onConditionTrue.payload?.string;
    onTrueBool = remoteData.onConditionTrue.payload?.boolean;
    onTrueInt = remoteData.onConditionTrue.payload?.integer;
    onTrueDecimal = remoteData.onConditionTrue.payload?.decimal;
    onTrueList = remoteData.onConditionTrue.payload?.list;
    onTrueMap = remoteData.onConditionTrue.payload?.map;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 40),
      child: Stack(
        children: [
          Form(
            key: formKey,
            onChanged: () {
              setState(() {});
            },
            child: Wrap(
              children: [
                // MARK: base config
                Container(
                  width: 350,
                  height: 350,
                  decoration: BoxDecoration(
                    border: Border.all(color: kBaseColor),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        color: kBaseColor,
                        padding: const EdgeInsets.symmetric(
                          vertical: 4,
                          horizontal: 8,
                        ),
                        child: const Text('Config Target'),
                      ),
                      const SizedBox(height: 16),

                      // key
                      Padding(
                        padding: const EdgeInsets.only(left: 8),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            dynamicIdentifier,
                            const SizedBox(height: 16),

                            // override
                            CPCheckbox(
                              checked: hasOverride,
                              onChanged: (isChecked) {
                                hasOverride = isChecked;
                                setState(() {});
                              },
                              label: 'Override',
                            ),

                            // override values
                            if (hasOverride)
                              Container(
                                padding: const EdgeInsetsGeometry.symmetric(
                                  vertical: 8,
                                ),
                                child: Column(
                                  children: [
                                    // override version
                                    CPTextField(
                                      initialValue:
                                          remoteData.override?.version,
                                      label: 'Version',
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
                                        overrideVersion = value;
                                      },
                                    ),
                                    const SizedBox(height: 8),

                                    // override condition
                                    CPTextDropDown(
                                      initialValue:
                                          remoteData.override?.condition,
                                      label: 'Condition',
                                      labelWidth: 100,
                                      dropdownOptions: kConfigConditions,
                                      onChanged: (value) {
                                        overrideCondition = value;
                                      },
                                    ),
                                  ],
                                ),
                              ),
                          ],
                        ),
                      ),

                      const Divider(height: 16),

                      //target OS
                      Padding(
                        padding: const EdgeInsets.only(left: 8),
                        child: compareTargets(
                          configList: remoteData.targetOS,
                          masterList: widget.masterListTarget,
                          destinationList: targetOs,
                        ),
                      ),
                      const Divider(height: 16),

                      // target User
                      Padding(
                        padding: const EdgeInsets.only(left: 8),
                        child: compareTargets(
                          configList: remoteData.allowList,
                          masterList: widget.masterListAllow,
                          destinationList: allowList,
                        ),
                      ),
                    ],
                  ),
                ),

                // MARK: on condition false
                onCondition(false),

                // MARK: on condition True
                onCondition(true),
              ],
            ),
          ),

          // cancel, save button
          Positioned(
            right: 8,
            bottom: 8,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                CpButton(
                  onTap: () {
                    hasOverride = false;
                    widget.onCancel?.call();
                  },
                  label: 'cancel',
                ),

                const SizedBox(width: 8),

                CpButton(
                  label: 'save',
                  color: validationSuccess ? kOnTrueColor : kOnFalseColor,
                  onTap: () {
                    if (!(formKey.currentState?.validate() ?? false)) {
                      setState(() {});
                      return;
                    }

                    Map<String, dynamic> featureConfig = {
                      "featureKey": featureKey,
                      "featureValue": {
                        "allow": allowList,
                        "target": targetOs,
                        "override": hasOverride
                            ? {
                                'version': overrideVersion,
                                'condition': overrideCondition,
                              }
                            : null,
                        "onConditionFalse": {
                          "enabled": onFalseEnabled,
                          "visible": onFalseVisible,
                          "payload": {
                            "string": onFalseString,
                            "boolean": onFalseBool,
                            "integer": onFalseInt,
                            "decimal": onFalseDecimal,
                            "list": onFalseList,
                            "map": onFalseMap,
                          },
                        },
                        "onConditionTrue": {
                          "enabled": onTrueEnabled,
                          "visible": onTrueVisible,
                          "payload": {
                            "string": onTrueString,
                            "boolean": onTrueBool,
                            "integer": onTrueInt,
                            "decimal": onTrueDecimal,
                            "list": onTrueList,
                            "map": onTrueMap,
                          },
                        },
                      },
                    };
                    widget.onSave.call(featureConfig);
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
