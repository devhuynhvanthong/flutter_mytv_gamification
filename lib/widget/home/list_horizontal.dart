import 'package:b2c_app_htv_phone_flutter/repositorys/model/content/content_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../common_widget/image/image_network.dart';

class ListHorizontal extends StatelessWidget {
  const ListHorizontal(
      {super.key,
      required this.listItem,
      this.isLarge = false,
      required this.onItemClick});

  final List<ContentItem> listItem;
  final bool isLarge;
  final ValueChanged<ContentItem> onItemClick;

  final radioWidthWithDeviceSmall = 0.426;
  final radioWidthWithDeviceLarge = 0.565;
  final radioHeightWithWidth = 1 / 1.78;

  @override
  Widget build(BuildContext context) {
    final posterWidth = MediaQuery.of(context).size.width *
        (isLarge ? radioWidthWithDeviceLarge : radioWidthWithDeviceSmall);

    final posterHeight = posterWidth * radioHeightWithWidth;
    return ConstrainedBox(
      constraints: BoxConstraints(maxHeight: posterHeight + 20.h),
      child: ListView.separated(
          scrollDirection: Axis.horizontal,
          itemBuilder: (context, index) {
            final item = listItem[index];
            return GestureDetector(
              onTap: () => onItemClick.call(item),
              child: Column(children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(5.r),
                  child: SizedBox(
                    height: posterHeight,
                    width: posterWidth,
                    child: ImageNetwork(
                      item.imageUrl ?? "",
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
                Container(
                  margin: EdgeInsets.only(left: 2.w, top: 2.h),
                  width: posterWidth - 2.w,
                  child: Text(
                    item.name ?? "",
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 10.sp,
                      color: Colors.white,
                    ),
                  ),
                )
              ]),
            );
          },
          separatorBuilder: (_, __) => SizedBox(width: 5.w),
          itemCount: listItem.length),
    );
  }
}
