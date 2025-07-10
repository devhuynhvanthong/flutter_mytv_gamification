import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../common_widget/image/image_network.dart';
import '../../repositorys/model/content/content_item.dart';

class ItemNewsForm extends StatelessWidget {
  const ItemNewsForm({super.key, required this.item, required this.onItemClick});

  final ContentItem item;
  final ValueChanged<ContentItem> onItemClick;

  final radioWidthWithDevice = 0.475;
  final radioHeightWithWidth = 0.5674;

  @override
  Widget build(BuildContext context) {
    final deviceWidth = MediaQuery
        .of(context)
        .size
        .width;
    final itemWidth = deviceWidth * radioWidthWithDevice;
    final posterHeight = itemWidth * radioHeightWithWidth;

    return ConstrainedBox(
      constraints: BoxConstraints(
          maxHeight: posterHeight + 20.h, maxWidth: itemWidth),
      child: GestureDetector(
        onTap: () => onItemClick.call(item),
        child: Column(
            children: [
              SizedBox(
                  height: posterHeight,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(5.r),
                    child: ImageNetwork(item.imageUrl ?? "", fit: BoxFit.fill),
                  )
              ),
              Text(item.name ?? "",
                  style: TextStyle(color: Colors.white, fontSize: 10.sp)),
            ]
        ),
      ),
    );
  }
}
