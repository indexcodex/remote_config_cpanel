import 'package:dart_client/remote_config/const/color.dart';
import 'package:dart_client/_core/model/condition_data.dart';
import 'package:flutter/material.dart';

import '../../_core/model/feature_config.dart';
import '../widget/cp_button.dart';
import '../widget/cp_cross_check_text.dart';
import '../widget/cp_key_value_text.dart';

class MdShowFeatureConfig extends StatefulWidget {
  const MdShowFeatureConfig({
    required this.featureConfigKey,
    required this.featureConfigData,
    required this.onDelete,
    required this.masterListTarget,
    required this.masterListAllow,
    this.onEdit,
    super.key,
  });

  final VoidCallback? onEdit;
  final Function(String value)? onDelete;
  final String featureConfigKey;
  final FeatureConfig featureConfigData;
  final List<String> masterListTarget;
  final List<String> masterListAllow;

  @override
  State<MdShowFeatureConfig> createState() => _MdShowFeatureConfigState();
}

class _MdShowFeatureConfigState extends State<MdShowFeatureConfig> {
  String get remoteKey {
    return widget.featureConfigKey;
  }

  FeatureConfig get remoteData {
    return widget.featureConfigData;
  }

  // bool showDeleteOverlay = false;

  Widget overrideData(FeatureConfig remoteData) {
    if (remoteData.override == null) {
      return const CpCrossCheckText(label: 'Override: none');
    }
    final version = remoteData.override?.version ?? "999.999.999";
    final condition = remoteData.override?.condition ?? ">=";

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const CpCrossCheckText(checked: true, label: 'Override'),
        Text('Version: $version'),
        Text('Condition: $condition'),
      ],
    );
  }

  /// tag a list data as checked or unchecked by comparing
  /// the master list with the feature config list
  Widget compareTargets(List<String> remoteData, List<String> localData) {
    return Wrap(
      runSpacing: 8,
      // loop through local target OS data
      children: List.generate(localData.length, (int i) {
        // check if local data exists in remote data
        if (remoteData.contains(localData[i].toLowerCase())) {
          // if exists, return a checkmark
          return CpCrossCheckText(
            checked: true,
            label: localData[i],
            margin: const EdgeInsets.only(right: 8),
          );
        }
        // else, return a cross
        return CpCrossCheckText(
          label: localData[i],
          margin: const EdgeInsets.only(right: 8),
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
              CpCrossCheckText(checked: cData.enabled, label: 'Enabled'),
              const SizedBox(width: 8),
              CpCrossCheckText(checked: cData.visible, label: 'Visible'),
            ],
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CpKeyValueText('String', cData.payload?.string),
                CpKeyValueText('Boolean', cData.payload?.boolean),
                CpKeyValueText('Integer', cData.payload?.integer),
                CpKeyValueText('Decimal', cData.payload?.decimal),
                CpKeyValueText('List', cData.payload?.list),
                CpKeyValueText('Map', cData.payload?.map),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 40),
      child: Stack(
        children: [
          // control panel
          Wrap(
            children: [
              // MARK: config target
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
                          Text(remoteKey),
                          const SizedBox(height: 16),

                          // override
                          overrideData(remoteData),
                        ],
                      ),
                    ),

                    const Divider(height: 16),

                    //target OS
                    Padding(
                      padding: const EdgeInsets.only(left: 8),
                      child: compareTargets(
                        remoteData.targetOS,
                        widget.masterListTarget,
                      ),
                    ),
                    const Divider(height: 16),

                    // target User
                    Padding(
                      padding: const EdgeInsets.only(left: 8),
                      child: compareTargets(
                        remoteData.allowList,
                        widget.masterListAllow,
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

          // edit button
          Positioned(
            right: 8,
            bottom: 8,
            child: Row(
              children: [
                CpButton(
                  label: 'delete',
                  color: kOnFalseColor,
                  onTap: () => widget.onDelete?.call(remoteKey),
                ),

                const SizedBox(width: 8),

                CpButton(
                  label: 'edit',
                  color: kOnTrueColor,
                  onTap: widget.onEdit,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
