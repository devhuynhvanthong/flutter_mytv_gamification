import 'package:b2c_app_htv_phone_flutter/repositorys/style/app_color.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

class OtpWidget extends StatelessWidget {
  const OtpWidget(
      {super.key,
      required this.controller,
      this.onCompleted,
      this.length = 6,
      this.autoFocus = true});

  final TextEditingController controller;
  final Function(bool)? onCompleted;
  final int length;
  final bool autoFocus;

  @override
  Widget build(BuildContext context) {
    return PinCodeTextField(
      appContext: context,
      length: length,
      controller: controller,
      animationType: AnimationType.fade,
      keyboardType: TextInputType.number,
      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
      cursorColor: Colors.white,
      enableActiveFill: true,
      onChanged: (value) {
        if (onCompleted != null) {
          onCompleted!(value.length >= length);
        }
      },
      pinTheme: PinTheme(
          shape: PinCodeFieldShape.box,
          borderRadius: BorderRadius.circular(8),
          activeColor: Colors.transparent,
          selectedColor: Colors.transparent,
          inactiveColor: Colors.transparent,
          activeFillColor: AppColor.surface,
          selectedFillColor: AppColor.surface,
          inactiveFillColor: AppColor.surface),
      autoFocus: autoFocus,
    );
  }
}
