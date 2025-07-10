import 'package:b2c_app_htv_phone_flutter/common_widget/button/submit_button_widget.dart';
import 'package:b2c_app_htv_phone_flutter/l10n/generated/app_localizations.dart';
import 'package:b2c_app_htv_phone_flutter/repositorys/data/data_store.dart';
import 'package:b2c_app_htv_phone_flutter/repositorys/style/app_color.dart';
import 'package:b2c_app_htv_phone_flutter/repositorys/style/app_theme.dart';
import 'package:b2c_app_htv_phone_flutter/widget/notification/message_popup_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';

class PopupConfirm extends StatelessWidget {
  const PopupConfirm({super.key, required this.msg, required this.onConfirm});

  final String msg;
  final VoidCallback onConfirm;

  @override
  Widget build(BuildContext context) {
    AppLocalizations localizations = AppLocalizations.of(context)!;
    DataStorage dataStorage = GetIt.instance.get<DataStorage>();

    return Container(
      decoration: BoxDecoration(
        color: AppColor.secondary,
        borderRadius: BorderRadius.all(Radius.circular(AppTheme.radiusDefault)),
      ),
      padding: EdgeInsets.all(15),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        MessagePopupWidget(msg),
        Row(
          spacing: 10,
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Expanded(
                child: SubmitButton(localizations.skip,
                    backgroundColor: AppColor.colorGreyDisable, onClick: () {
              Navigator.of(context).pop();
            })),
            Expanded(
                child: SubmitButton(localizations.continue_title,
                    onClick: onConfirm)),
          ],
        )
      ]),
    );
  }
}
