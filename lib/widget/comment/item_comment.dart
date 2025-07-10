import 'package:b2c_app_htv_phone_flutter/ext/app_ext.dart';
import 'package:b2c_app_htv_phone_flutter/repositorys/controller/app_controller.dart';
import 'package:b2c_app_htv_phone_flutter/repositorys/style/app_color.dart';
import 'package:b2c_app_htv_phone_flutter/utils/app_util.dart';
import 'package:b2c_app_htv_phone_flutter/widget/comment/edit_action_bottom_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../repositorys/data/app_assets_image.dart';
import '../../repositorys/model/comment/comment.dart';

class ItemComment extends StatelessWidget {
  const ItemComment(
      {super.key,
      required this.comment,
      this.isMyComment = false,
      this.onEditComment,
      this.onDeleteComment});

  final Comment comment;
  final bool isMyComment;
  final Function(String, String)? onEditComment;
  final Function(String)? onDeleteComment;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10.w),
      decoration: BoxDecoration(
        color: AppColor.colorBackgroundNewsForm,
        border: Border.all(width: 1.w, color: Color(0xFF3C3D3E)),
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Column(children: [
        Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
          Image.asset(AppAssets.icRoundedLogoHTV, width: 24.w, height: 24.h),
          SizedBox(width: 10.w),
          Expanded(
              child: Row(children: [
            Flexible(
              child: Text(
                comment.username ?? "",
                style: TextStyle(color: Color(0xFFA0A0A0), fontSize: 12.sp),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            Text(
                comment.modifyAt.isNullOrEmpty()
                    ? " - 5 giờ truoc"
                    : " - ${AppUtils.timeAgoInVietnamese(AppUtils.convertDateToInt(comment.modifyAt))}",
                style: TextStyle(color: Color(0xFFA0A0A0), fontSize: 12.sp)),
          ])),
          const SizedBox(width: 5),
          Visibility(
            visible: isMyComment,
            child: GestureDetector(
                onTap: () {
                  if (comment.id == null) return;
                  AppController.showBottomSheet(
                      context,
                      EditActionBottomSheet(
                          onEdit: () {
                            Navigator.pop(context);
                            onEditComment?.call(comment.id!, comment.comment ?? '');
                          },
                          onDelete: () {
                            Navigator.pop(context);
                            onDeleteComment?.call(comment.id!);
                          },
                          onCancel: () => Navigator.pop(context)));
                },
                child: SvgPicture.asset(AppAssets.icThreeDotVertical,
                    width: 10.w, height: 24.h)),
          )
        ]),
        const SizedBox(height: 10),
        Row(children: [
          SizedBox(width: 34.w),
          Text(comment.comment ?? "",
              style: TextStyle(color: Color(0xFFC0C0C0), fontSize: 14.sp))
        ])
      ]),
    );
  }
}
