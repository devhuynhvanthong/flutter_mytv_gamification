import 'package:b2c_mytv_gamification_flutter/l10n/generated/app_localizations.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/data/app_assets.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/data/routes.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/style/app_color.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class FooterNavigationWidget extends StatelessWidget {
  const FooterNavigationWidget({super.key, required this.remainTimes});

  final int remainTimes;

  @override
  Widget build(BuildContext context) {
    AppLocalizations localizations = AppLocalizations.of(context)!;

    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            AppColor.footerTop,
            AppColor.footerBetween,
            AppColor.footerBottom
          ],
        ),
      ),
      width: double.infinity,
      alignment: Alignment.center,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 0.07.sw, vertical: 0.02.sh),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _featureItemWidget(
                AppAssets.icAddPlayTurn, localizations.add_play_turn, () {
              context.push(Routes.addPlayTurnScreen);
            }),
            _featureItemWidget(AppAssets.icRules, localizations.rules, () {
              context.push(Uri(path: Routes.rulesScreen, queryParameters: {
                QueryRouterParams.remainTimes: remainTimes.toString()
              }).toString());
            }),
            _featureItemWidget(AppAssets.icBonus, localizations.my_of, () {
              context.push(Uri(path: Routes.myBonusScreen, queryParameters: {
                QueryRouterParams.remainTimes: remainTimes.toString()
              }).toString());
            })
          ],
        ),
      ),
    );
  }
}

Widget _featureItemWidget(String icon, String title, VoidCallback onTap) {
  double size = 0.105.sw;
  return InkWell(
    onTap: onTap,
    child: Column(
      mainAxisSize: MainAxisSize.min,
      spacing: 5,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Image.asset(icon, width: size, height: size),
        Text(title, style: TextStyle(color: Colors.white, fontSize: 15.sp))
      ],
    ),
  );
}
