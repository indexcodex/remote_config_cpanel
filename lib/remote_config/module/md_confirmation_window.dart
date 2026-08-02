import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../widget/cp_button.dart';
import '../widget/custom_visibility.dart';

class MdConfirmationWindow extends StatelessWidget {
  const MdConfirmationWindow({
    super.key,
    this.visible = false,
    this.color = Colors.blueGrey,
    this.onNo,
    this.onYes,
    this.onClose,
    this.header = 'Header',
    this.initialMessage = 'Message Goes Here',
    this.onErrorMessage = 'An Error Occured',
    this.onSuccessMessage = 'Success',
    this.isLoading = false,
    this.isSuccess,
  });

  final bool visible;
  final Color color;
  final Function()? onNo;
  final Function()? onYes;
  final Function()? onClose;
  final String header;
  final String initialMessage;
  final String onErrorMessage;
  final String onSuccessMessage;
  final bool isLoading;
  final bool? isSuccess;

  Color get dynamicColor {
    return isLoading ? Colors.grey.withAlpha(100) : color;
  }

  Function()? get dynamicCallback {
    return isLoading ? null : onYes;
  }

  String get dynamicMessage {
    switch (isSuccess) {
      case null:
        return initialMessage;
      case true:
        return onSuccessMessage;
      case false:
        return onErrorMessage;
    }
  }

  Widget get stateIndicator {
    // isLoading = true: show loading widget if
    if (isLoading) {
      return const CupertinoActivityIndicator();
    }
    // isLoading = false:
    // - isSuccess = null: show nothing
    // - isSuccess = true: show check
    // - isSuccess = false: show cross
    switch (isSuccess) {
      case null:
        return const SizedBox.shrink();
      case true:
        return const Icon(Icons.check, color: Colors.green, size: 20);
      case false:
        return const Icon(Icons.close, color: Colors.red, size: 20);
    }
  }

  Widget get dynamicButton {
    if (isSuccess == null) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          CpButton(label: 'No', onTap: onNo),
          const SizedBox(width: 16),
          CpButton(label: 'Yes', color: dynamicColor, onTap: dynamicCallback),
        ],
      );
    }

    return CpButton(label: 'Close', onTap: onClose);
  }

  @override
  Widget build(BuildContext context) {
    return CustomVisibility(
      visible: visible,
      child: Container(
        decoration: BoxDecoration(
          color: Theme.of(context).scaffoldBackgroundColor.withAlpha(240),
          border: Border.all(color: color),
        ),
        child: Column(
          children: [
            // header
            Container(
              width: double.infinity,
              color: color,
              padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
              child: Row(
                children: [
                  Text(header),
                  const Expanded(child: SizedBox.shrink()),
                  stateIndicator,
                ],
              ),
            ),

            const Expanded(child: SizedBox.shrink()),

            // main config
            Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  width: 300,
                  child: Text(dynamicMessage, textAlign: TextAlign.center),
                ),
                const SizedBox(height: 16),
                dynamicButton,
              ],
            ),

            const Expanded(child: SizedBox.shrink()),
          ],
        ),
      ),
    );
  }
}
