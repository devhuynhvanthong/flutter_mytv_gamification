import 'package:b2c_app_htv_phone_flutter/repositorys/model/content/content_item.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../common_widget/image/image_network.dart';
import '../../repositorys/style/app_color.dart';

class ListChannel extends StatelessWidget {
  const ListChannel(
      {super.key, required this.listContent, required this.onItemClick});

  final List<ContentItem> listContent;
  final ValueChanged<ContentItem> onItemClick;

  @override
  Widget build(BuildContext context) {
    double radioWidthWithDevice = 0.317;
    double radioHeightWithWidth = 0.57;

    double itemWidth = MediaQuery.of(context).size.width * radioWidthWithDevice;
    double itemHeight = itemWidth * radioHeightWithWidth;
    return SizedBox(
      height: itemHeight,
      child: ListView.separated(
          separatorBuilder: (context, index) => SizedBox(width: 4.w),
          scrollDirection: Axis.horizontal,
          itemCount: listContent.length,
          itemBuilder: (context, index) {
            ContentItem item = listContent[index];
            return GestureDetector(
              onTap: () => onItemClick.call(item),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(5),
                child: Container(
                  color: AppColor.colorBackgroundChannelItem,
                  width: itemWidth,
                  child: ImageNetwork(item.imageUrl, fit: BoxFit.fill),
                ),
              ),
            );
          }),
    );
  }
}
