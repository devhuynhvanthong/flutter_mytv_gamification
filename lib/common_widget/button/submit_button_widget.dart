import 'package:b2c_mytv_gamification_flutter/repositorys/style/app_color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SubmitButton extends StatelessWidget {
  const SubmitButton(
    this.title, {
    super.key,
    this.onClick,
    this.backgroundColor,
    this.isWrap,
    this.fontSize,
  });

  final bool? isWrap;
  final double? fontSize;
  final String title;
  final VoidCallback? onClick;
  final Color? backgroundColor;

  @override
  Widget build(BuildContext context) {
    BoxDecoration decoration = BoxDecoration(
      gradient: LinearGradient(
        colors: [AppColor.buttonGameLeft, AppColor.buttonGameRight],
      ),
      border: Border.all(color: AppColor.buttonGameBorder),
      borderRadius: BorderRadius.circular(50),
    );

    if (backgroundColor != null) {
      decoration = BoxDecoration(
        color: backgroundColor,
        border: Border.all(color: backgroundColor!),
        borderRadius: BorderRadius.circular(50),
      );
    }
    return SizedBox(
      height: 37,
      width: isWrap == true ? null : double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          padding: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(50),
          ),
        ),
        onPressed: onClick,
        child: Ink(
          decoration: decoration,
          child: Container(
            alignment: Alignment.center,
            padding: const EdgeInsets.symmetric(horizontal: 13),
            child: Text(
              title,
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: fontSize ?? 16.sp,
                letterSpacing: 0.5,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
