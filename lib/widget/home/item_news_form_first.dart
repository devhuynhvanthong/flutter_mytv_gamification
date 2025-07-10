import 'package:b2c_app_htv_phone_flutter/common_widget/image/image_network.dart';
import 'package:b2c_app_htv_phone_flutter/repositorys/style/app_color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../repositorys/model/content/content_item.dart';

class ItemNewsFormFirst extends StatelessWidget {
  const ItemNewsFormFirst(
      {super.key, required this.item, required this.onItemClick});

  final ContentItem item;
  final ValueChanged<ContentItem> onItemClick;

  final radioWidthWithDevice = 0.7253;
  final radioHeightWithWidth = 0.5625;

  @override
  Widget build(BuildContext context) {
    final deviceWidth = MediaQuery.of(context).size.width;
    final itemWidth = deviceWidth * radioWidthWithDevice;
    final posterHeight = itemWidth * radioHeightWithWidth;

    return ConstrainedBox(
      constraints:
          BoxConstraints(maxHeight: posterHeight + 120.h, maxWidth: itemWidth),
      child: GestureDetector(
        onTap: () => onItemClick.call(item),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          SizedBox(
              height: posterHeight,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(5.r),
                child: ImageNetwork(item.imageUrl ?? "", fit: BoxFit.fill),
              )),
          const SizedBox(height: 4),
          Text(item.name ?? "",
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w800)),
          const SizedBox(height: 6),
          Text(item.desc ?? "",
              maxLines: 4,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(color: AppColor.textGreySecond, fontSize: 13.sp))
        ]),
      ),
    );
  }
}
