import 'package:flutter/material.dart';

import '../const/color.dart';
import '../../_core/model/master_list.dart';
import '../../_core/model/version_condition.dart';
import '../widget/cp_button.dart';
import '../widget/cp_key_value_text.dart';

class MdShowMainConfig extends StatefulWidget {
  const MdShowMainConfig({
    required this.main,
    required this.masterList,
    this.onEdit,
    super.key,
  });

  final VersionCondition main;
  final MasterList masterList;
  final VoidCallback? onEdit;

  @override
  State<MdShowMainConfig> createState() => _MdShowMainConfigState();
}

class _MdShowMainConfigState extends State<MdShowMainConfig> {
  final formKey = GlobalKey<FormState>();
  bool get validationSuccess => formKey.currentState?.validate() ?? true;

  VersionCondition get main {
    return widget.main;
  }

  MasterList get masterList {
    return widget.masterList;
  }

  @override
  Widget build(BuildContext context) {
    // MARK: main version
    return Form(
      key: formKey,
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
              padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
              child: const Text('Main Config'),
            ),

            // main config
            Container(
              width: 350,
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CpKeyValueText('Version', main.version),
                  CpKeyValueText('Condition', main.condition),
                  CpKeyValueText('Device List', masterList.target),
                  CpKeyValueText('User List', masterList.allow),
                ],
              ),
            ),
            // save button
            Align(
              alignment: Alignment.centerRight,
              child: CpButton(
                label: 'edit',
                margin: const EdgeInsets.all(8),
                color: validationSuccess ? kOnTrueColor : kOnFalseColor,
                onTap: widget.onEdit,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
