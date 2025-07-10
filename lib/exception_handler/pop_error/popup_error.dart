import 'package:b2c_app_htv_phone_flutter/l10n/generated/app_localizations.dart';
import 'package:b2c_app_htv_phone_flutter/repositorys/style/app_color.dart';
import 'package:b2c_app_htv_phone_flutter/widget/notification/popup_message.dart';
import 'package:flutter/material.dart';

import '../../repositorys/style/app_theme.dart';

abstract class PopupError {

  @protected
  Future<void> showPopupError(BuildContext context, String message) async {
    return showDialog<void>(
        barrierDismissible: false,
        context: context,
        builder: (contextCurrent) {
          return Dialog(
            backgroundColor: AppColor.secondary,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppTheme.radiusDefault)),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: PopupMessage(msg: message),
            ),
          );
        });
  }

  @protected
  Future<void> showPopupDeleteDevice(BuildContext context, {required String message, required VoidCallback onLogin}) async {
    return showDialog<void>(
        barrierDismissible: false,
        context: context,
        builder: (contextCurrent) {
          AppLocalizations localizations = AppLocalizations.of(contextCurrent)!;
          return PopScope(
            canPop: false,
            child: Dialog(
              backgroundColor: AppColor.secondary,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppTheme.radiusDefault)),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: PopupMessage(msg: message, labelButton: localizations.login, onClick: () {
                  Navigator.of(contextCurrent).pop();
                  onLogin();
                }),
              ),
            ),
          );
        });
  }
}