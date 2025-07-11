import 'package:b2c_mytv_gamification_flutter/repositorys/data/app_assets.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/style/app_color.dart';
import 'package:flutter/cupertino.dart';

class TextGameWidget extends StatelessWidget {
  const TextGameWidget(this.message,
      {super.key, this.fontWeight, this.fontSize, this.textAlign});

  final String message;
  final FontWeight? fontWeight;
  final double? fontSize;
  final TextAlign? textAlign;

  @override
  Widget build(BuildContext context) {
    return Text(
      message,
      textAlign: textAlign ?? TextAlign.center,
      style: TextStyle(
        height: 0,
        color: AppColor.textPopupSuccess,
        fontFamily: AppAssets.fontSVvnKitten,
        fontWeight: fontWeight,
        fontSize: fontSize,
      ),
    );
  }
}
