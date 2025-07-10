import 'package:b2c_app_htv_phone_flutter/l10n/generated/app_localizations.dart';
import 'package:b2c_app_htv_phone_flutter/repositorys/enum/enum_popup_success_game.dart';
import 'package:b2c_app_htv_phone_flutter/repositorys/style/app_color.dart';
import 'package:b2c_app_htv_phone_flutter/repositorys/style/app_theme.dart';
import 'package:b2c_app_htv_phone_flutter/router/router_config.dart';
import 'package:b2c_app_htv_phone_flutter/widget/popup/popup_message.dart';
import 'package:b2c_app_htv_phone_flutter/widget/popup/popup_success_game.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PopupController {
  PopupController._privateConstructor();

  static Future<void> showPopupMessage(BuildContext context, String message) {
    return showDialog<void>(
        barrierDismissible: false,
        context: context,
        builder: (contextCurrent) {
          return Dialog(
            backgroundColor: Colors.white,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppTheme.radiusDefault)),
            child: Padding(
              padding: const EdgeInsets.all(15),
              child: PopupMessage(msg: message),
            ),
          );
        });
  }

  static Future<void> showPopupDeleteDevice(BuildContext context,
      {required String message, required VoidCallback onLogin}) {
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
                child: PopupMessage(
                    msg: message,
                    labelButton: localizations.login,
                    onClick: () {
                      Navigator.of(contextCurrent).pop();
                      onLogin();
                    }),
              ),
            ),
          );
        });
  }

  static Future<void> showPopupSuccessGame(
      {required EnumPopupSuccessGame type,
      required VoidCallback onButtonClick}) {
    return showDialog<void>(
        barrierDismissible: false,
        context: rootKey.currentContext!,
        builder: (contextCurrent) {
          return PopScope(
            canPop: false,
            child: PopupSuccessGame(type: type),
          );
        });
  }
}
