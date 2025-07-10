import 'package:b2c_app_htv_phone_flutter/common_widget/image/image_network.dart';
import 'package:b2c_app_htv_phone_flutter/ext/app_ext.dart';
import 'package:b2c_app_htv_phone_flutter/repositorys/data/app_assets_image.dart';
import 'package:b2c_app_htv_phone_flutter/repositorys/model/content/content_item.dart';
import 'package:b2c_app_htv_phone_flutter/repositorys/style/app_color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../utils/app_util.dart';

class ItemNewsNewest extends StatelessWidget {
  const ItemNewsNewest(
      {super.key, required this.item, required this.isFirstItem, required this.onItemClick, required this.onCommentClick});

  final ContentItem item;
  final bool isFirstItem;
  final Function(ContentItem item) onItemClick;
  final Function() onCommentClick;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onItemClick.call(item),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 8.w),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          ItemNewsNewestHeader(
            isFirstItem: isFirstItem,
            time: calculateTime(item.publishDate),
            category: item.cateName,
            onCommentClick: () => onCommentClick.call(),
          ),
          ItemNewsNewestContent(
              title: item.name, desc: item.desc, imageUrl: item.imageUrl),
        ]),
      ),
    );
  }
}

class ItemNewsNewestHeader extends StatelessWidget {
  const ItemNewsNewestHeader(
      {super.key, required this.isFirstItem, this.time, this.category, this.onCommentClick});

  final bool isFirstItem;
  final String? time;
  final String? category;
  final Function()? onCommentClick;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 26.h,
      child: Row(
        children: [
          Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Expanded(
                    child: Container(
                        width: 1.5.w,
                        color: isFirstItem
                            ? Colors.transparent
                            : Color(0xff3B4046))),
                Container(
                  width: 8,
                  height: 8,
                  decoration:
                      BoxDecoration(color: Colors.red, shape: BoxShape.circle),
                ),
                Expanded(
                    child: Container(width: 1.5.w, color: Color(0xff3B4046))),
              ]),
          const SizedBox(width: 10),
          Expanded(
              child: Text(
            (time ?? "") + (!category.isNullOrEmpty() ? " | $category" : ""),
            style: TextStyle(color: Color(0xff777A7F), fontSize: 12.sp),
          )),
          GestureDetector(
            onTap:  () => onCommentClick?.call(),
            child: SizedBox(
                width: 20,
                height: 20,
                child: SvgPicture.asset(AppAssets.icCommentNews)),
          ),
          const SizedBox(width: 10),
        ],
      ),
    );
  }
}

class ItemNewsNewestContent extends StatelessWidget {
  const ItemNewsNewestContent(
      {super.key, this.title, this.desc, this.imageUrl});

  final String? title;
  final String? desc;
  final String? imageUrl;

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(width: 3.5),
          Container(width: 1.5.w, color: Color(0xff3B4046)),
          const SizedBox(width: 14),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(right: 6.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 10),
                  Text(
                    title ?? "",
                    textAlign: TextAlign.justify,
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 15.sp,
                        fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 10),
                  Text(desc ?? "",
                      textAlign: TextAlign.justify,
                      style: TextStyle(
                          color: AppColor.textGreySecond, fontSize: 15.sp)),
                  const SizedBox(height: 4),
                  ConstrainedBox(
                    constraints: BoxConstraints(
                      maxWidth: MediaQuery.of(context).size.width -
                          40.w, // Adjust padding
                    ),
                    child: AspectRatio(
                        aspectRatio: 1.78,
                        child: ClipRRect(
                            borderRadius: BorderRadius.circular(5),
                            child: ImageNetwork(imageUrl, fit: BoxFit.cover))),
                  ),
                  const SizedBox(height: 10),
                  ConstrainedBox(
                    constraints: BoxConstraints(
                      maxWidth: MediaQuery.of(context).size.width -
                          40.w, // Adjust padding
                    ),
                    child: Container(height: 1.5.h, color: Color(0xff3B4046)),
                  ),
                  const SizedBox(height: 8),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}

String calculateTime(String? publishDate) {
  final publishTime =
      AppUtils.convertDateToInt(publishDate) ?? AppUtils.getCurrentTime();
  final currentTime = AppUtils.getCurrentTime();

  final diffInMillis = currentTime - publishTime;
  final diffInHour = Duration(milliseconds: diffInMillis).inHours;

  if (diffInHour < 24) {
    final diffInMinutes = Duration(milliseconds: diffInMillis).inMinutes;
    if (diffInMinutes < 60) {
      final diffInSeconds = Duration(milliseconds: diffInMillis).inSeconds;
      if (diffInSeconds < 60) {
        return "$diffInSeconds giây";
      }
      return "$diffInMinutes phút";
    }
    return "$diffInHour giờ";
  }
  return "${(diffInHour / 24).floor()} ngày";
}
