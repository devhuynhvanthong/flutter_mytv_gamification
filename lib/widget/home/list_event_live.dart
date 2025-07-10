import 'package:b2c_app_htv_phone_flutter/common_widget/image/image_network.dart';
import 'package:b2c_app_htv_phone_flutter/repositorys/style/app_color.dart';
import 'package:b2c_app_htv_phone_flutter/utils/app_util.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../l10n/generated/app_localizations.dart';
import '../../repositorys/model/content/content_item.dart';

class ListEventLive extends StatelessWidget {
  const ListEventLive(
      {super.key, required this.listItem, required this.onItemClick});

  final List<ContentItem> listItem;
  final ValueChanged<ContentItem> onItemClick;

  final radioWidthWithScreen = 0.64;
  final radioPosterHeightWithWidth = 1.78;

  final dateFormat = "HH:mm dd-MM-yyyy";

  @override
  Widget build(BuildContext context) {
    AppLocalizations localizations = AppLocalizations.of(context)!;

    final screenWidth = MediaQuery.of(context).size.width;
    final itemWidth = screenWidth * radioWidthWithScreen;
    final posterHeight = itemWidth / radioPosterHeightWithWidth;

    return ConstrainedBox(
      constraints: BoxConstraints(maxHeight: posterHeight + 70.h),
      child: ListView.separated(
          scrollDirection: Axis.horizontal,
          itemBuilder: (context, index) {
            final item = listItem[index];

            int statusLive = -1;

            late String txtTime;
            late String txtLive;

            final dateInMillis = AppUtils.convertTimeToMillis(
                    "${item.startTime} ${item.date}",
                    format: dateFormat) ??
                -1;
            final endDateInMillis = AppUtils.convertTimeToMillis(
                    "${item.endTime} ${item.endDate}",
                    format: dateFormat) ??
                -1;

            final currentTimeInMillis = DateTime.now().millisecondsSinceEpoch;
            if (currentTimeInMillis < endDateInMillis &&
                currentTimeInMillis > dateInMillis) {
              statusLive = 0; // status live
              txtTime = localizations.event_start_at(item.startTime ?? "");
              txtLive = localizations.event_live;
            } else if (currentTimeInMillis < dateInMillis) {
              statusLive = 1; // status coming soon
              txtTime = "${item.startTime} ${item.date}";
              txtLive = localizations.event_coming_soon;
            } else {
              statusLive = 2; // status end
              txtTime = "${item.endTime} ${item.endDate}";
              txtLive = localizations.event_end;
            }

            return GestureDetector(
              onTap: () => onItemClick.call(item),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8.r),
                child: ColoredBox(
                  color: AppColor.colorBackgroundItemContentLive,
                  child: Stack(children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                            width: itemWidth,
                            height: posterHeight,
                            child: ImageNetwork(item.imageUrl ?? "",
                                fit: BoxFit.fill)),
                        SizedBox(
                          width: itemWidth,
                          child: Padding(
                            padding: EdgeInsets.only(left: 6.w, top: 6.h),
                            child: Text(
                              item.name ?? "",
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                  color: Colors.white, fontSize: 12.sp),
                            ),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.only(left: 6.w, top: 2.h),
                          child: Text(txtTime,
                              style: TextStyle(
                                  color: Color(0x61FFFFFF), fontSize: 11.sp)),
                        ),
                        Padding(
                          padding: EdgeInsets.only(left: 6.w, top: 2.h),
                          child: Row(children: [
                            Visibility(
                              visible: statusLive == 0,
                              child: SizedBox(
                                  width: 10.w,
                                  height: 10.h,
                                  child: Image.asset(
                                    "assets/images/ic_ceeshow_online_red.png",
                                    fit: BoxFit.fill,
                                  )),
                            ),
                            Text(txtLive,
                                style: TextStyle(
                                    fontSize: 11.sp,
                                    color: switch (statusLive) {
                                      0 => AppColor.colorRedLive,
                                      1 => AppColor.primary,
                                      2 => AppColor.colorGreyThird,
                                      _ => AppColor.colorGreyThird
                                    }))
                          ]),
                        )
                      ],
                    ),
                    Positioned(
                        right: 8.w,
                        bottom: 8.h,
                        child: ConstrainedBox(
                          constraints:
                              const BoxConstraints(maxWidth: 28, maxHeight: 28),
                          child: IconButton(
                            padding: EdgeInsets.zero,
                            onPressed: () {
                              // Handle button press
                            },
                            style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.blue,
                                shape: const CircleBorder()),
                            icon: const Icon(Icons.play_arrow_rounded,
                                size: 28, color: Colors.white),
                          ),
                        ))
                  ]),
                ),
              ),
            );
          },
          separatorBuilder: (context, index) => SizedBox(width: 8.w),
          itemCount: listItem.length),
    );
  }
}
