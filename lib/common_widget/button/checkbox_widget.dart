import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart' as material;

import '../../repositorys/style/app_color.dart';

class CheckBox extends StatelessWidget {
  const CheckBox(this.isCheck, {super.key, required this.onChanged});

  final bool isCheck;
  final Function(bool) onChanged;

  @override
  Widget build(BuildContext context) {
    return material.Checkbox(
        side: BorderSide(
          color: AppColor.textGreySecond,
          width: 2,
        ),
        activeColor: AppColor.primary,
        value: isCheck,
        onChanged: (isTick) {
          onChanged(isTick ?? false);
        },
        materialTapTargetSize: material.MaterialTapTargetSize.shrinkWrap,
        visualDensity: material.VisualDensity.compact);
  }
}
