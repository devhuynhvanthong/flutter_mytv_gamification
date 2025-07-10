import 'package:b2c_app_htv_phone_flutter/common_widget/button/submit_button_widget.dart';
import 'package:b2c_app_htv_phone_flutter/l10n/generated/app_localizations.dart';
import 'package:b2c_app_htv_phone_flutter/widget/notification/message_popup_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class PopupMessage extends StatelessWidget {
  const PopupMessage(
      {super.key, required this.msg, this.onClick, this.labelButton});

  final String msg;
  final String? labelButton;
  final VoidCallback? onClick;

  @override
  Widget build(BuildContext context) {
    AppLocalizations localizations = AppLocalizations.of(context)!;

    return Column(mainAxisSize: MainAxisSize.min, children: [
      MessagePopupWidget(msg),
      SubmitButton(labelButton ?? localizations.cancel, onClick: () {
        onClick?.call();
        Navigator.of(context).pop();
      })
    ]);
  }
}
