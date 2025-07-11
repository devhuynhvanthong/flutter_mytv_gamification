import 'package:b2c_mytv_gamification_flutter/repositorys/style/app_color.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ButtonBackWidget extends StatelessWidget {
  const ButtonBackWidget({super.key, this.onBack});
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onBack,
      child: Container(
        width: 30,
        height: 30,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [AppColor.buttonGameLeft, AppColor.buttonGameRight],
          ),
          color: AppColor.secondary,
          border: Border.all(color: AppColor.buttonGameBorder),
          borderRadius: BorderRadius.circular(50),
        ),
        child: Center(
          child: Padding(
            padding:
            const EdgeInsets.only(right: 4, left: 1, top: 4, bottom: 4),
            child: Icon(Icons.arrow_back_ios_new_sharp,
                size: 18.sp, color: Colors.white),
          ),
        ),
      ),
    );
  }

}