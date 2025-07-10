import 'package:b2c_app_htv_phone_flutter/repositorys/style/app_color.dart';
import 'package:b2c_app_htv_phone_flutter/widget/home/item_news_form.dart';
import 'package:b2c_app_htv_phone_flutter/widget/home/item_news_form_first.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../repositorys/model/content/content_item.dart';

class ListNewsForm extends StatelessWidget {
  const ListNewsForm(
      {super.key, required this.items, required this.onItemClick});

  final List<ContentItem> items;
  final ValueChanged<ContentItem> onItemClick;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
              topLeft: Radius.circular(5.r), bottomLeft: Radius.circular(5.r)),
          color: AppColor.colorBackgroundNewsForm),
      constraints: BoxConstraints(maxHeight: 295.h),
      padding: EdgeInsets.only(left: 8.w, top: 8.h, bottom: 8.h),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            ItemNewsFormFirst(item: items[0], onItemClick: onItemClick),
            const SizedBox(width: 8),
            SizedBox(
              height: 320.h,
              child: GridView.builder(
                  scrollDirection: Axis.horizontal,
                  shrinkWrap: true,
                  physics: ClampingScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 8,
                      crossAxisSpacing: 8),
                  itemBuilder: (context, index) => ItemNewsForm(
                      item: items[index], onItemClick: onItemClick),
                  itemCount: items.length - 1),
            ),
          ],
        ),
      ),
    );
  }
}
