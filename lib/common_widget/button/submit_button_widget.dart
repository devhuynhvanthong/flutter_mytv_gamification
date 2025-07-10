import 'package:b2c_app_htv_phone_flutter/repositorys/style/app_color.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../repositorys/style/app_theme.dart';

class SubmitButton extends StatelessWidget {
  const SubmitButton(this.title,
      {super.key,
      this.enabled = true,
      required this.onClick,
      this.backgroundColor});

  final bool enabled;
  final String title;
  final VoidCallback onClick;
  final Color? backgroundColor;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 43,
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: enabled ? (backgroundColor ??AppColor.primary) : AppColor.secondary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppTheme.radiusDefault),
          ),
          padding: EdgeInsets.zero,
          textStyle: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
          ),
        ),
        onPressed: () {
          if (enabled) {
            onClick();
          }
        },
        child: Text(
          title,
          style: TextStyle(
            color: enabled ? Colors.white : Color(0xFF6B7280),
            letterSpacing: 0.5,
            fontSize: 15,
          ),
        ),
      ),
    );
  }
}
