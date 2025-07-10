import 'package:b2c_app_htv_phone_flutter/ext/app_ext.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../l10n/generated/app_localizations.dart';
import '../../repositorys/model/content/content_item.dart';
import '../../repositorys/style/app_color.dart';
import '../../utils/app_util.dart';

class ListWatching extends StatelessWidget {
  const ListWatching(
      {super.key, required this.listItem, required this.onItemClick});

  final List<ContentItem> listItem;
  final ValueChanged<ContentItem> onItemClick;

  final radioWidthWithDevice = 0.426;
  final radioImgHeightWithWidth = 1 / 1.77;

  @override
  Widget build(BuildContext context) {
    AppLocalizations localizations = AppLocalizations.of(context)!;

    final deviceWidth = MediaQuery.of(context).size.width;

    final itemWidth = deviceWidth * radioWidthWithDevice;
    final imgHeight = itemWidth * radioImgHeightWithWidth;

    return ConstrainedBox(
        constraints: BoxConstraints(
            maxHeight: imgHeight + 20.h, maxWidth: double.infinity),
        child: ListView.separated(
          separatorBuilder: (context, index) => SizedBox(width: 6.w),
          itemCount: listItem.length,
          scrollDirection: Axis.horizontal,
          itemBuilder: (context, index) {
            final item = listItem[index];
            return GestureDetector(
              onTap: () => onItemClick.call(item),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    IgnorePointer(
                      child: Stack(children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(5),
                          child: SizedBox(
                              width: itemWidth,
                              height: imgHeight,
                              child: Image.network(item.imageUrl ?? "",
                                  fit: BoxFit.fill)),
                        ),
                        Positioned(
                            left: 2.w,
                            bottom: 6.h,
                            child: Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(3.r),
                                color: const Color(0x990a0a0a),
                              ),
                              padding: EdgeInsets.symmetric(
                                  horizontal: 4.w, vertical: 2.h),
                              child: Text(AppUtils.parseDuration(item.duration.toString()),
                                  style: TextStyle(
                                      fontSize: 12.sp, color: Colors.white)),
                            )),
                        Positioned(
                            right: 2.w,
                            bottom: 6.h,
                            child: Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(3.r),
                                color: AppColor.primary,
                              ),
                              padding: EdgeInsets.symmetric(
                                  horizontal: 2.w, vertical: 1.h),
                              child: Row(children: [
                                Icon(
                                  Icons.playlist_play_rounded,
                                  size: 20,
                                  color: Colors.white,
                                ),
                                Text(item.totalEpisode.toString(),
                                    style: TextStyle(
                                        fontSize: 12.sp, color: Colors.white)),
                              ]),
                            )),
                        Positioned(
                            bottom: 1.h,
                            left: 4.w,
                            right: 4.w,
                            child: LinearProgressIndicator(
                              value: int.parse(item.breakPoint ?? "0") /
                                  int.parse((item.duration ?? 1).toString()),
                              minHeight: 3.h,
                              borderRadius: BorderRadius.circular(5.r),
                              valueColor: AlwaysStoppedAnimation<Color>(
                                  AppColor.primary),
                              backgroundColor: Color(0xff6B7280),
                            ))
                      ]),
                    ),
                    Container(
                      margin: EdgeInsets.only(left: 2.w, top: 2.h),
                      width: itemWidth - 2.w,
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
        ));
  }
}
