import 'package:b2c_mytv_gamification_flutter/l10n/generated/app_localizations.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/controller/game_controller.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/data/app_assets.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/data/routes.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/style/app_color.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/style/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';

import 'message_popup_widget.dart';

class PopupMessage extends StatelessWidget {
  const PopupMessage(
      {super.key, required this.msg, this.onClick, this.labelButton});

  final String msg;
  final String? labelButton;
  final VoidCallback? onClick;

  @override
  Widget build(BuildContext context) {
    AppLocalizations localizations = AppLocalizations.of(context)!;
    final GameController gameController = GetIt.instance.get<GameController>();

    return Column(mainAxisSize: MainAxisSize.min, children: [
      Image.asset(AppAssets.icInfo, width: 0.2.sw, height: 0.2.sw),
      MessagePopupWidget(msg),
      TextButton(
          onPressed: () {
            final currentRoute = GoRouter
                .of(context)
                .state
                .matchedLocation;
            if (currentRoute == Routes.splashScreen) {
              gameController.pushCloseGame();
            } else {
              Navigator.of(context).pop();
            }
          },
          child: Container(
              width: double.infinity,
              height: 0.05.sh,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: AppColor.secondary,
                borderRadius: BorderRadius.circular(AppTheme.radiusDefault),
              ),
              child: Text(localizations.cancel,
                  style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 15.sp))))
    ]);
  }
}
