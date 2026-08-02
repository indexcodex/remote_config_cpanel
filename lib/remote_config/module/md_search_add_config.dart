import 'package:flutter/material.dart';

import '../const/color.dart';
import '../widget/cp_button.dart';
import '../widget/cp_textfield.dart';

class MdSearchAddConfig extends StatelessWidget {
  const MdSearchAddConfig({super.key, this.onChanged, this.onButtonClicked});

  final Function(String value)? onChanged;
  final void Function()? onButtonClicked;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // search config
        CPTextField(label: '', hintText: 'search config', onChanged: onChanged),

        const SizedBox(height: 16),

        // add config
        CpButton(
          label: 'Add New Config',
          width: 200,
          radius: 100,
          color: kBaseColor,
          onTap: onButtonClicked,
        ),
      ],
    );
  }
}
