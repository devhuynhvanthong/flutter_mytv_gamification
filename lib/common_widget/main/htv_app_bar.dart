import 'package:b2c_app_htv_phone_flutter/repositorys/data/app_assets_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../repositorys/style/app_color.dart';

class HtvAppBar extends AppBar {
  final VoidCallback onSearchPressed;
  final VoidCallback onNotificationsPressed;
  final VoidCallback onAccountPressed;

  HtvAppBar({
    super.key,
    required this.onSearchPressed,
    required this.onNotificationsPressed,
    required this.onAccountPressed,
  }) : super(
          backgroundColor: AppColor.appBarColor,
          leadingWidth: 90.w,
          leading: Padding(
              padding: EdgeInsets.only(left: 10.w),
              child: Image.asset(AppAssets.icHTV)),
          actions: [
            IconButton(
                onPressed: onSearchPressed,
                icon: const Icon(
                  Icons.search,
                  color: Colors.white,
                )),
            IconButton(
                onPressed: onNotificationsPressed,
                icon: const Icon(
                  Icons.notifications,
                  color: Colors.white,
                )),
            IconButton(
                onPressed: onAccountPressed,
                icon: const Icon(
                  Icons.account_circle_outlined,
                  color: Colors.white,
                ))
          ],
        );
}
