import 'package:b2c_app_htv_phone_flutter/repositorys/model/content/content_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../common_widget/image/image_network.dart';

class ListTopContent extends StatelessWidget {
  const ListTopContent(
      {super.key, required this.contentList, required this.onItemClick});

  final List<ContentItem> contentList;
  final ValueChanged<ContentItem> onItemClick;

  @override
  Widget build(BuildContext context) {
    final posterWidth = MediaQuery.of(context).size.width * 0.65;
    final posterHeight = posterWidth / 1.78;
    final imgTagHeight = 55.h;

    return ConstrainedBox(
      constraints:
          BoxConstraints(maxHeight: posterHeight + imgTagHeight - 12.h),
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        shrinkWrap: true,
        physics: const ClampingScrollPhysics(),
        itemCount: contentList.length,
        separatorBuilder: (context, index) => SizedBox(
          width: 5.w,
        ),
        itemBuilder: (context, index) {
          final item = contentList[index];
          final imgTagWidth = index < 9 ? (55 * 0.75).w : 55.w;

          return GestureDetector(
            onTap: () => onItemClick.call(item),
            child: SizedBox(
              width: posterWidth,
              child: Stack(children: [
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: SizedBox(
                      width: posterWidth,
                      height: posterHeight,
                      child: ImageNetwork(
                        item.imageUrl,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                  Container(
                    margin: EdgeInsetsDirectional.only(start: 54.w, top: 6.w),
                    child: Text(
                      item.name ?? "",
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(color: Colors.white, fontSize: 12.sp),
                    ),
                  ),
                  Container(
                    margin: EdgeInsetsDirectional.only(start: 54.w),
                    child: Text("${item.year} . ${item.country}",
                        style: TextStyle(
                            color: const Color(0xffB0BABF), fontSize: 11.sp)),
                  )
                ]),
                Positioned(
                  bottom: 0,
                  left: 5,
                  child: SizedBox(
                    width: imgTagWidth,
                    height: imgTagHeight,
                    child: ImageNetwork(
                      item.imageTag,
                      fit: BoxFit.cover,
                    ),
                  ),
                )
              ]),
            ),
          );
        },
      ),
    );
  }
}
