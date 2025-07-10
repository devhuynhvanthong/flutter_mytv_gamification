import 'dart:developer';

import 'package:b2c_app_htv_phone_flutter/ext/app_ext.dart';
import 'package:b2c_app_htv_phone_flutter/repositorys/controller/app_controller.dart';
import 'package:b2c_app_htv_phone_flutter/repositorys/enum/enum_layout_type.dart';
import 'package:b2c_app_htv_phone_flutter/repositorys/model/cate_item/cate_item.dart';
import 'package:b2c_app_htv_phone_flutter/widget/home/list_event_live.dart';
import 'package:b2c_app_htv_phone_flutter/widget/home/list_news_form.dart';
import 'package:b2c_app_htv_phone_flutter/widget/home/list_shorts.dart';
import 'package:b2c_app_htv_phone_flutter/widget/home/page_view_banner.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../repositorys/model/content/content_item.dart';
import '../../repositorys/model/view_more/view_more_obj.dart';
import 'list_channel.dart';
import 'list_horizontal.dart';
import 'list_top_content.dart';
import 'list_watching.dart';

class Cate extends StatelessWidget {
  const Cate({super.key, required this.index, required this.data, required this.onItemClick});

  final int index;
  final CateItem data;
  final Function(ContentItem) onItemClick;

  @override
  Widget build(BuildContext context) {
    final listItem = data.listItem ?? [];

    log("------------- layoutType: ${data.name} ${data.layoutType}");

    return listItem.isEmpty
        ? SizedBox.shrink()
        : Padding(
            padding: data.layoutType.toInt() == EnumLayoutType.banner
                ? const EdgeInsets.all(0)
                : EdgeInsets.all(5.w),
            child: Column(children: [
              data.layoutType.toInt() != EnumLayoutType.banner
                  ? Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        Flexible(
                          flex: 1,
                          child: Container(
                            padding: EdgeInsets.symmetric(vertical: 10.h),
                            width: double.infinity,
                            child: Text(
                              data.name ?? "",
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w800),
                            ),
                          ),
                        ),
                        data.viewMore.toInt() == 1
                            ? IconButton(
                                onPressed: () {},
                                icon: const Icon(
                                  Icons.arrow_forward_ios,
                                  color: Colors.white,
                                  size: 20,
                                ))
                            : const SizedBox.shrink()
                      ],
                    )
                  : const SizedBox.shrink(),
              buildCateItem(data.layoutType.toInt(), listItem, context)
            ]));
  }

  Widget buildCateItem(int? layoutType, List<ContentItem> listItem, BuildContext context) {
    return switch (layoutType ?? -1) {
      EnumLayoutType.banner => PageViewBanner(
          listItem: listItem,
          onItemClick: (item) {},
        ),
      EnumLayoutType.watching => ListWatching(
          listItem: listItem,
          onItemClick: onItemClick,
        ),
      EnumLayoutType.eventLive =>
        ListEventLive(listItem: listItem, onItemClick: (item) {}),
      EnumLayoutType.horizontalSmall => ListHorizontal(
          listItem: listItem, onItemClick: onItemClick, isLarge: false),
      EnumLayoutType.horizontalLarge => ListHorizontal(
          listItem: listItem, onItemClick: onItemClick , isLarge: true),
      EnumLayoutType.top => ListTopContent(
          contentList: listItem,
          onItemClick: (item) {},
        ),
      EnumLayoutType.newsDropdown => const SizedBox.shrink(),
      EnumLayoutType.newNonDropdown => const SizedBox.shrink(),
      EnumLayoutType.newsHot => const SizedBox.shrink(),
      EnumLayoutType.newsTrend => const SizedBox.shrink(),
      EnumLayoutType.newsForm => ListNewsForm(
          items: listItem,
          onItemClick: (item) {},
        ),
      EnumLayoutType.notification => const SizedBox.shrink(),
      EnumLayoutType.channel => ListChannel(
          listContent: listItem,
          onItemClick: (item) {},
        ),
      EnumLayoutType.short =>
        ListShorts(listItem: listItem, onItemClick: (item) {}),
      EnumLayoutType.tagTvShow => const SizedBox.shrink(),
      int() => const SizedBox.shrink(),
    };
  }
}
