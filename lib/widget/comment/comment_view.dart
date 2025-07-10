
import 'package:b2c_app_htv_phone_flutter/repositorys/controller/app_controller.dart';
import 'package:b2c_app_htv_phone_flutter/widget/comment/htv_comment_dialog.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../repositorys/data/app_assets_image.dart';
import '../../router/router_config.dart';

class CommentView extends StatelessWidget {
  const CommentView({super.key, required this.onSubmit});

  final Function(String) onSubmit;

  @override
  Widget build(BuildContext context) {
    final isCommentSuccess = ValueNotifier(true);

    return ValueListenableBuilder(
      valueListenable: isCommentSuccess,
      builder: (context, value, child) {
        return Visibility(
          visible: value,
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
            color: Color(0xFF3E3E3E),
            child: Row(
              children: [
                Image.asset(AppAssets.icRoundedLogoHTV,
                    width: 30.w, height: 30.h),
                const SizedBox(width: 10),
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      isCommentSuccess.value = false;
                      final response = AppController.showBottomSheet(
                          navigatorKey.currentContext ?? context,
                          HtvCommentDialog(onSubmit: (comment) {
                        onSubmit.call(comment);
                      }));
                      response.then((value) {
                        isCommentSuccess.value = true;
                      });
                    },
                    child: Container(
                      padding: EdgeInsets.all(10.w),
                      decoration: BoxDecoration(
                          color: Color(0xFF313033),
                          borderRadius: BorderRadius.circular(16.r)),
                      child: Text(
                        "Thêm bình luận...",
                        style: TextStyle(
                            fontSize: 13.sp, color: Color(0xFFA0A0A0)),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                SvgPicture.asset(
                  AppAssets.icSendMessage,
                  width: 20.w,
                  height: 20.h,
                )
              ],
            ),
          ),
        );
      },
    );
  }
}
