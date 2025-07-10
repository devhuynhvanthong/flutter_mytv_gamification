import 'package:b2c_app_htv_phone_flutter/l10n/generated/app_localizations.dart';
import 'package:b2c_app_htv_phone_flutter/repositorys/data/data_store.dart';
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
    DataStorage dataStorage = GetIt.instance.get<DataStorage>();
    return Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(localizations.notification,
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 20.sp,
                  fontWeight: FontWeight.bold),
              textAlign: TextAlign.center),
          Text(
              localizations
                  .version_notification(dataStorage.deviceInfo.versionName),
              style: TextStyle(color: Colors.white, fontSize: 15.sp),
              textAlign: TextAlign.center),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 15),
            child: Text(msg,
                style: TextStyle(color: Colors.white, fontSize: 15.sp),
                textAlign: TextAlign.center),
          ),
        ]);
  }
}
