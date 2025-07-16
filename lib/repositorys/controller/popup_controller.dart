import 'dart:ui' as ui;

import 'package:b2c_mytv_gamification_flutter/l10n/generated/app_localizations.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/enum/enum_popup_success_game.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/model/ctkm_present_map/ctkm_present_map.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/model/spin_wheel_result/spin_wheel_result.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/style/app_color.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/style/app_theme.dart';
import 'package:b2c_mytv_gamification_flutter/router/router_config.dart';
import 'package:b2c_mytv_gamification_flutter/state_management/detail_artifact_state/detail_artifact_bloc.dart';
import 'package:b2c_mytv_gamification_flutter/state_management/home_state/home_event.dart';
import 'package:b2c_mytv_gamification_flutter/widget/background_screen/background_screen.dart';
import 'package:b2c_mytv_gamification_flutter/widget/detail_artifact/detail_artifact.dart';
import 'package:b2c_mytv_gamification_flutter/widget/popup/popup_message.dart';
import 'package:b2c_mytv_gamification_flutter/widget/popup/popup_success_game.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PopupController {
  PopupController._privateConstructor();

  static Future<void> showPopupMessage(
      BuildContext context, String message) async {
    showDialog<void>(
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
      {required String message, required VoidCallback onLogin}) async {
    showDialog<void>(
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
      SpinWheelResult? spinWheelResult,
      VoidCallback? onDismiss}) async {
    showDialog<void>(
        barrierDismissible: false,
        context: rootKey.currentContext!,
        builder: (contextCurrent) {
          return PopScope(
              canPop: false,
              child: PopupSuccessGame(
                  type: type,
                  spinWheelResult: spinWheelResult,
                  onDismiss: onDismiss));
        });
  }

  static Future<void> showPopupDetail(
      {required String giftId,
      required String transactionId}) async {
    showDialog<void>(
        context: rootKey.currentContext!,
        useSafeArea: false,
        builder: (contextCurrent) {
          return Scaffold(
            body: BackgroundScreen(
              child: SafeArea(
                  child: SizedBox(
                width: double.infinity,
                height: double.infinity,
                child: BlocProvider<DetailArtifactBloc>(
                    create: (_) => DetailArtifactBloc(),
                    child: DetailArtifactWidget(
                        giftId: giftId,
                        transactionId: transactionId)),
              )),
            ),
          );
        });
  }
}
