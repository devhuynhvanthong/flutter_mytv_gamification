import 'package:b2c_app_htv_phone_flutter/utils/app_util.dart';
import 'package:b2c_app_htv_phone_flutter/widget/news/item_news_newest.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../common_widget/image/image_network.dart';
import '../../repositorys/data/app_assets_image.dart';
import '../../repositorys/model/content/content_item.dart';
import '../../repositorys/style/app_color.dart';

class ItemNewsCommon extends StatelessWidget {
  const ItemNewsCommon({super.key, required this.item, required this.onItemClick, required this.onCommentClick});

  final ContentItem item;
  final Function(ContentItem item) onItemClick;
  final Function() onCommentClick;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onItemClick.call(item),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 12.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ConstrainedBox(
              constraints:
                  BoxConstraints(maxWidth: AppUtils.getScreenWidth(context)),
              child: AspectRatio(
                aspectRatio: 1.78,
                child: ClipRRect(
                    borderRadius: BorderRadius.circular(5),
                    child: ImageNetwork(item.imageUrl, fit: BoxFit.cover)),
              ),
            ),
            const SizedBox(height: 10),
            Text(
              item.name ?? "",
              textAlign: TextAlign.justify,
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 10),
            Text(item.desc ?? "",
                textAlign: TextAlign.justify,
                style: TextStyle(color: AppColor.textGreySecond, fontSize: 15.sp)),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(calculateTime(item.publishDate),
                    style: TextStyle(color: Color(0xff777A7F), fontSize: 12.sp)),
                GestureDetector(
                  onTap: () => onCommentClick.call(),
                  child: SizedBox(
                      width: 20,
                      height: 20,
                      child: SvgPicture.asset(AppAssets.icCommentNews)),
                )
              ],
            ),
            const SizedBox(height: 10),
            ConstrainedBox(
              constraints: BoxConstraints(
                maxWidth: AppUtils.getScreenWidth(context),
              ),
              child: Container(height: 1.5.h, color: Color(0xff3B4046)),
            ),
            const SizedBox(height: 15)
          ],
        ),
      ),
    );
  }
}
