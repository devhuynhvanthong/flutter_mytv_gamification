import 'package:b2c_mytv_gamification_flutter/repositorys/data/app_assets.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class FooterTurnHome extends StatelessWidget {
  const FooterTurnHome({super.key});

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Stack(fit: StackFit.expand, alignment: Alignment.center, children: [
        Padding(
          padding: EdgeInsets.only(top: 0.02.sh),
          child: Image.asset(AppAssets.imgBackgroundBelowFooter,
              fit: BoxFit.fill),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 0.025.sw),
          child: Image.asset(AppAssets.imgBackgroundAboveFooter,
              fit: BoxFit.fitHeight, width: double.infinity),
        )
      ]),
    );
  }

}