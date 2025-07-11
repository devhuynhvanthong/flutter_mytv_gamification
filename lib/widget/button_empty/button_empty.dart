import 'package:b2c_mytv_gamification_flutter/repositorys/style/app_color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ButtonEmptyWidget extends StatelessWidget {
  const ButtonEmptyWidget({super.key, required this.onTap, required this.text});
  final VoidCallback onTap;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(50),
        color: AppColor.onTextButtonEmpty,
      ),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Text(text,
              style: TextStyle(
                  color: AppColor.textButtonEmpty,
                  fontWeight: FontWeight.w700,
                  fontSize: 15.sp)),
        ),
      ),
    );
  }

}