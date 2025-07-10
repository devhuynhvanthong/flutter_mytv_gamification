import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../utils/app_util.dart';

class EditActionBottomSheet extends StatelessWidget {
  const EditActionBottomSheet(
      {super.key,
      required this.onEdit,
      required this.onDelete,
      required this.onCancel});

  final Function() onEdit;
  final Function() onDelete;
  final Function() onCancel;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 6.h, right: 6.w, left: 6.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          GestureDetector(
            onTap: onEdit,
            child: Container(
                width: AppUtils.getScreenWidth(context),
                padding: EdgeInsets.symmetric(vertical: 12.h),
                decoration: BoxDecoration(
                    color: Color(0xFF1F2530),
                    borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(8.r),
                        topRight: Radius.circular(8.r))),
                child: Text(
                  "Chỉnh sửa",
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white, fontSize: 13.sp),
                )),
          ),
          Container(
              width: AppUtils.getScreenWidth(context),
              height: 1.h,
              color: Color(0xFF3C3D3E)),
          GestureDetector(
            onTap: onDelete,
            child: Container(
                width: AppUtils.getScreenWidth(context),
                padding: EdgeInsets.symmetric(vertical: 12.h),
                decoration: BoxDecoration(
                    color: Color(0xFF121720),
                    borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(8.r),
                        bottomRight: Radius.circular(8.r))),
                child: Text(
                  "Xóa",
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white, fontSize: 13.sp),
                )),
          ),
          const SizedBox(height: 5),
          GestureDetector(
            onTap: onCancel,
            child: Container(
                width: AppUtils.getScreenWidth(context),
                padding: EdgeInsets.symmetric(vertical: 12.h),
                decoration: BoxDecoration(
                    color: Color(0xFF1F2530),
                    borderRadius: BorderRadius.circular(8.r)),
                child: Text("Hủy",
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white, fontSize: 13.sp))),
          )
        ],
      ),
    );
  }
}
