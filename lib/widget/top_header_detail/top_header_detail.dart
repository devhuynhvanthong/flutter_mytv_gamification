import 'package:b2c_mytv_gamification_flutter/repositorys/data/app_assets.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TopHeaderDetail extends StatelessWidget {
  const TopHeaderDetail(
      {super.key,
      required this.title,
      this.height,
      this.fit,
      this.isShowBackground});

  final String title;
  final double? height;
  final BoxFit? fit;
  final bool? isShowBackground;

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Stack(
        alignment: Alignment.topCenter,
        children: [
          SizedBox(
            height: height,
            child: Visibility(
              visible: isShowBackground ?? true,
              child: Image.asset(AppAssets.imgHeaderDetailArtifact,
                  fit: fit ?? BoxFit.fitHeight),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 5),
            child: Center(
              child: Text(
                title.toUpperCase(),
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w700),
              ),
            ),
          )
        ],
      ),
    );
  }
}
