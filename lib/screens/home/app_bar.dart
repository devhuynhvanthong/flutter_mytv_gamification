import 'package:b2c_mytv_gamification_flutter/l10n/generated/app_localizations.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/data/app_assets.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/style/app_color.dart';
import 'package:b2c_mytv_gamification_flutter/widget/button_back/button_back.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppBarHome extends StatefulWidget {
  const AppBarHome({super.key, required this.count, this.onBack});

  final int count;
  final VoidCallback? onBack;

  @override
  State<StatefulWidget> createState() {
    return _AppBarHomeState();
  }
}

class _AppBarHomeState extends State<AppBarHome> {
  @override
  Widget build(BuildContext context) {
    AppLocalizations localizations = AppLocalizations.of(context)!;
    return Row(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ButtonBackWidget(onBack: widget.onBack),
          Stack(alignment: Alignment.centerLeft, children: [
            Container(
              padding: const EdgeInsets.symmetric(vertical: 9),
              alignment: Alignment.centerRight,
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [AppColor.buttonGameLeft, AppColor.buttonGameRight],
                  ),
                  color: AppColor.secondary,
                  border: Border.all(color: AppColor.buttonGameBorder),
                  borderRadius: BorderRadius.only(
                      topRight: Radius.circular(50),
                      bottomRight: Radius.circular(50)),
                ),
                child: Padding(
                  padding: const EdgeInsets.only(
                      left: 20, right: 5, top: 1, bottom: 1),
                  child: Text(localizations.count_turn(widget.count.toString()),
                      style: TextStyle(color: Colors.white, fontSize: 13.sp)),
                ),
              ),
            ),
            Transform.translate(
                offset: Offset(-15, 0),
                child: Image.asset(AppAssets.icWheel, width: 30, height: 30)),
          ])
        ]);
  }
}
