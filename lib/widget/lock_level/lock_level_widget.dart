import 'package:b2c_app_htv_phone_flutter/repositorys/model/warning_config/warning_config.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class LockLevelWidget extends StatelessWidget {
  const LockLevelWidget(this.warningConfig, {super.key});

  final WarningConfig? warningConfig;

  @override
  Widget build(BuildContext context) {
    if (warningConfig == null ||
        warningConfig?.level?.trim().isNotEmpty != true) {
      return SizedBox.shrink();
    }

    return Container(
      height: 17,
      width: 17,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Colors.transparent,
        border: Border.all(
          color: Colors.yellow,
          width: 1,
        ),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        warningConfig?.level?.trim() ?? "",
        style: TextStyle(
            color: Colors.yellow, fontSize: 10, fontWeight: FontWeight.bold),
      ),
    );
  }
}
