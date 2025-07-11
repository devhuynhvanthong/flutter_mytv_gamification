import 'package:b2c_mytv_gamification_flutter/repositorys/style/app_color.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BackgroundDetail extends StatelessWidget {
  const BackgroundDetail({
    super.key,
    required this.child,
    required this.headers,
    this.isScrollable,
  });

  final Widget child;
  final Widget headers;
  final bool? isScrollable;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColor.buttonGameRight, AppColor.buttonGameLeft],
        ),
        color: AppColor.secondary,
        border: Border.all(color: AppColor.buttonGameBorder),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(35.r),
          topRight: Radius.circular(35.r),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: MediaQuery.of(context).size.width - 70.r,
            height: 0.055.sh,
            alignment: Alignment.topCenter,
            child: headers,
          ),
          Expanded(
              child: Visibility(
                  replacement: child,
                  visible: isScrollable ?? true,
                  child: SingleChildScrollView(child: child))),
        ],
      ),
    );
  }
}
