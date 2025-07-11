import 'package:b2c_mytv_gamification_flutter/l10n/generated/app_localizations.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/data/data_store.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get_it/get_it.dart';

class MessagePopupWidget extends StatelessWidget {
  const MessagePopupWidget(this.msg, {super.key});

  final String msg;

  @override
  Widget build(BuildContext context) {
    AppLocalizations localizations = AppLocalizations.of(context)!;
    return Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(localizations.title_popup_error_api,
              style: TextStyle(
                  color: Colors.black,
                  fontSize: 20.sp,
                  fontWeight: FontWeight.bold),
              textAlign: TextAlign.center),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 15),
            child: Text(msg,
                style: TextStyle(color: Colors.black, fontSize: 15.sp),
                textAlign: TextAlign.center),
          ),
        ]);
  }
}
