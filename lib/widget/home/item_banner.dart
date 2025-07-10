import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../common_widget/image/image_network.dart';
import '../../repositorys/style/app_color.dart';

class ItemBanner extends StatelessWidget {
  const ItemBanner(
      {super.key, required this.imageUrl, required this.contentName});

  final String imageUrl;
  final String contentName;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      // Ensures the Stack fills the carousel item
      children: [
        // Background Image
        ImageNetwork(
          imageUrl,
          fit: BoxFit.cover,
        ),
        // Text at Bottom Left
        Positioned(
          left: 16,
          bottom: 16,
          child: Row(children: [
            Text(
              contentName, // R// eplace with your text
              style: TextStyle(
                color: AppColor.textGreySecond,
                fontSize: 11.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
            Text(
              " | TV Show", // Replace with your text
              style: TextStyle(
                color: AppColor.colorGreyDisable,
                fontSize: 11.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
          ]),
        ),
        // Button at Bottom Right
        Positioned(
          right: 16,
          bottom: 20,
          child: Row(children: [
            IconButton(
                onPressed: () {},
                icon: const Icon(Icons.add_rounded, size: 30, color: AppColor.colorWhite1)),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 28, maxHeight: 28),
              child: IconButton(
                padding: EdgeInsets.zero,
                onPressed: () {
                  // Handle button press
                },
                style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue, shape: const CircleBorder()),
                icon: const Icon(Icons.play_arrow_rounded,
                    size: 28, color: Colors.white),
              ),
            ),
          ]),
        )
      ],
    );
  }
}