import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../repositorys/data/app_assets_image.dart';
import '../../repositorys/style/app_color.dart';

class HtvCommentDialog extends StatefulWidget {
  const HtvCommentDialog({super.key, required this.onSubmit, this.text});

  final Function(String) onSubmit;
  final String? text;

  @override
  State<HtvCommentDialog> createState() => _HtvCommentDialogState();
}

class _HtvCommentDialogState extends State<HtvCommentDialog> {
  final _controller = TextEditingController();
  final _focusNode = FocusNode();

  @override
  void initState() {
    _controller.text = widget.text ?? '';
    _focusNode.requestFocus();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
      color: Color(0xFF3E3E3E),
      child: Row(
        children: [
          Image.asset(AppAssets.icRoundedLogoHTV, width: 30.w, height: 30.h),
          const SizedBox(width: 10),
          Expanded(
            child: Container(
              padding: EdgeInsets.all(10.w),
              decoration: BoxDecoration(
                  color: Color(0xFF313033),
                  borderRadius: BorderRadius.circular(16.r)),
              child: TextField(
                controller: _controller,
                focusNode: _focusNode,
                onSubmitted: (comment) {
                  if(comment.isEmpty) return;
                  widget.onSubmit(comment);
                  _controller.clear();
                  Navigator.pop(context);
                },
                cursorColor: AppColor.primary,
                decoration: InputDecoration(
                  isDense: true,
                  contentPadding: EdgeInsets.zero,
                  border: InputBorder.none,
                  hintText: "Thêm bình luận...",
                  hintStyle:
                      TextStyle(fontSize: 13.sp, color: Color(0xFFA0A0A0)),
                ),
                style: TextStyle(fontSize: 13.sp, color: Colors.white),
              ),
            ),
          ),
          const SizedBox(width: 10),
          GestureDetector(
            onTap: () {
              if(_controller.text.isEmpty) return;
              widget.onSubmit(_controller.text);
              _controller.clear();
              Navigator.pop(context);
            },
            child: SvgPicture.asset(
              AppAssets.icSendMessage,
              width: 20.w,
              height: 20.h,
            ),
          )
        ],
      ),
    );
    ;
  }
}
