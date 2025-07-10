import 'package:b2c_app_htv_phone_flutter/repositorys/style/app_color.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../repositorys/style/app_theme.dart';

class TextInputField extends StatefulWidget {
  final TextEditingController controller;
  final Widget? suffixIcon;
  final String? hintText;
  final TextInputType? textInputType;
  final List<TextInputFormatter>? inputFormatters;
  final VoidCallback? onClickSuffixIcon;
  final String? label;
  final Color? labelColor;
  final bool? isPassword;
  final double? borderRadius;

  const TextInputField(
      {super.key,
      required this.controller,
      this.suffixIcon,
      this.hintText,
      this.textInputType,
      this.inputFormatters,
      this.onClickSuffixIcon,
      this.label,
      this.labelColor,
      this.isPassword,
      this.borderRadius});

  @override
  State<StatefulWidget> createState() {
    return _TextInputFieldState();
  }
}

class _TextInputFieldState extends State<TextInputField> {
  final _isEyePassword = ValueNotifier<bool>(false);

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: widget.label != null ? 8 : 0,
      children: [
        widget.label != null
            ? Align(
                alignment: Alignment.centerLeft,
                child: Text(widget.label!,
                    style: TextStyle(
                        color: widget.labelColor ?? AppColor.textGreySecond,
                        fontSize: 15.sp)))
            : SizedBox.shrink(),
        Container(
          decoration: BoxDecoration(
            color: AppColor.secondary,
            borderRadius: BorderRadius.circular(widget.borderRadius ?? AppTheme.radiusDefault),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: ValueListenableBuilder(
            valueListenable: _isEyePassword,
            builder: (_, isEyePassword, __) {
              return Row(
                children: [
                  Expanded(
                    flex: 1,
                    child: TextField(
                        obscureText:
                            (widget.isPassword ?? false) && !isEyePassword,
                        textAlign: TextAlign.start,
                        controller: widget.controller,
                        style: TextStyle(color: Colors.white, fontSize: 15.sp),
                        keyboardType: widget.textInputType,
                        inputFormatters: widget.inputFormatters,
                        cursorColor: AppColor.primary,
                        decoration: InputDecoration(
                            contentPadding: EdgeInsets.all(0),
                            hintText: widget.hintText,
                            hintStyle:
                                TextStyle(color: AppColor.textGreySecond),
                            border: InputBorder.none)),
                  ),
                  widget.suffixIcon != null
                      ? InkWell(
                          onTap: widget.onClickSuffixIcon,
                          child: widget.suffixIcon)
                      : (widget.isPassword == true
                          ? IconButton(
                              icon: Icon(
                                isEyePassword
                                    ? Icons.visibility
                                    : Icons.visibility_off,
                                color: Colors.grey,
                              ),
                              onPressed: () {
                                _isEyePassword.value = !_isEyePassword.value;
                              },
                            )
                          : SizedBox.shrink()),
                ],
              );
            },
          ),
        ),
      ],
    );
  }
}
