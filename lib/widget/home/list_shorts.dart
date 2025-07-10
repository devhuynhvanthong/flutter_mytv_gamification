import 'package:b2c_app_htv_phone_flutter/repositorys/model/content/content_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../common_widget/image/image_network.dart';

class ListShorts extends StatelessWidget {
  const ListShorts(
      {super.key, required this.listItem, required this.onItemClick});

  final List<ContentItem> listItem;
  final ValueChanged<ContentItem> onItemClick;

  final radioWidthWithDevice = 0.43;
  final radioHeightWithWidth = 1.6;

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final posterWidth = screenWidth * radioWidthWithDevice;
    final posterHeight = posterWidth * radioHeightWithWidth;

    return ConstrainedBox(
      constraints: BoxConstraints(maxHeight: posterHeight),
      child: ListView.separated(
          scrollDirection: Axis.horizontal,
          itemBuilder: (context, index) => GestureDetector(
                onTap: () => onItemClick.call(listItem[index]),
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: posterWidth),
                  child: Stack(
                    children: [
                      SizedBox(
                        width: posterWidth,
                        height: posterHeight,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(6.r),
                          child: ImageNetwork(listItem[index].imageUrl ?? "",
                              fit: BoxFit.fill),
                        ),
                      ),
                      Positioned(
                          bottom: 5,
                          child: Container(
                            width: posterWidth,
                            padding: EdgeInsets.symmetric(horizontal: 5.w),
                            child: Text(listItem[index].name ?? "",
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white,
                                    fontSize: 12.sp)),
                          ))
                    ],
                  ),
                ),
              ),
          separatorBuilder: (context, index) => const SizedBox(width: 6),
          itemCount: listItem.length),
    );
  }
}
