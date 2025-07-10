import 'package:b2c_app_htv_phone_flutter/repositorys/style/app_color.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../repositorys/style/app_theme.dart';

class SubmitButton extends StatelessWidget {
  const SubmitButton(
      this.title, {
        super.key,
        required this.onClick,
        this.backgroundColor,
      });

  final String title;
  final VoidCallback onClick;
  final Color? backgroundColor;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      width: double.infinity,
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
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [AppColor.buttonGameLeft, AppColor.buttonGameRight],
            ),
            color: AppColor.secondary,
            border: Border.all(color: AppColor.buttonGameBorder),
            borderRadius: BorderRadius.circular(50),
          ),
          child: Container(
            alignment: Alignment.center,
            child: Text(
              title,
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 16.sp,
                letterSpacing: 0.5,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
