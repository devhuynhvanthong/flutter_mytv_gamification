import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class EmptyWidget extends StatelessWidget {
  const EmptyWidget(this.message, {super.key});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Column(
        spacing: 10,
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(Icons.error_outline, size: 50),
          Text(message, style: TextStyle(color: Colors.white, fontSize: 13.sp)),
        ]);
  }
}
