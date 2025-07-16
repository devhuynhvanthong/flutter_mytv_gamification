import 'package:b2c_mytv_gamification_flutter/common_widget/image/image_network.dart';
import 'package:b2c_mytv_gamification_flutter/common_widget/loading/loading_widget.dart';
import 'package:b2c_mytv_gamification_flutter/l10n/generated/app_localizations.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/controller/popup_controller.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/enum/enum_type_history_item.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/model/history_item/history_item.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/style/app_color.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/style/app_theme.dart';
import 'package:b2c_mytv_gamification_flutter/state_management/my_bonus_state/my_bonus_bloc.dart';
import 'package:b2c_mytv_gamification_flutter/state_management/my_bonus_state/my_bonus_state.dart';
import 'package:b2c_mytv_gamification_flutter/widget/button_empty/button_empty.dart';
import 'package:b2c_mytv_gamification_flutter/widget/empty/empty_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TabBonus extends StatefulWidget {
  const TabBonus({super.key});

  @override
  State<StatefulWidget> createState() {
    return _TabBonusState();
  }
}

class _TabBonusState extends State<TabBonus>
    with AutomaticKeepAliveClientMixin {
  @override
  Widget build(BuildContext context) {
    super.build(context);
    AppLocalizations localizations = AppLocalizations.of(context)!;

    return BlocSelector<MyBonusBloc, MyBonusState, List<HistoryItem>?>(
      selector: (state) => state.myBonus,
      builder: (BuildContext context, state) {
        List<HistoryItem>? bonus = state;
        if (bonus == null) {
          return Container(
              height: double.infinity,
              alignment: Alignment.center,
              child: LoadingProgressIndicator(
                  isBackground: false));
        }

        if (bonus.isEmpty) {
          return Center(
            child: Column(
              spacing: 15,
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                EmptyWidget(
                    title: localizations.text_title_empty_bonus,
                    subTitle: localizations.text_subtitle_empty_bonus),
                ButtonEmptyWidget(
                  text: localizations.text_button_empty_bonus,
                  onTap: () => Navigator.pop(context),
                )
              ],
            ),
          );
        }
        return ListView.separated(
          key: Key("tab-bonus"),
          shrinkWrap: true,
          physics: const ScrollPhysics(),
          separatorBuilder: (_, __) => SizedBox(height: 0.015.sh),
          itemCount: bonus.length,
          itemBuilder: (_, index) {
            final HistoryItem item = bonus[index];
            return Container(
              decoration: BoxDecoration(
                color: AppColor.backgroundMissionItem,
                borderRadius: BorderRadius.circular(AppTheme.radiusDefault),
              ),
              child: Padding(
                padding: const EdgeInsets.all(15),
                child: Row(
                    spacing: 15,
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        flex: 40,
                        child: AspectRatio(
                            aspectRatio: 1,
                            child: ImageNetwork(item.getImage(),
                                loadingColor: AppColor.textButtonEmpty,
                                fit: BoxFit.contain)),
                      ),
                      Expanded(
                          flex: 50,
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            spacing: 5,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Column(
                                mainAxisSize: MainAxisSize.min,
                                spacing: 5,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(item.getName(),
                                      style: TextStyle(
                                          fontSize: 15.sp,
                                          fontWeight: FontWeight.bold)),
                                  Visibility(
                                    visible:
                                        item.expireDate?.isNotEmpty == true,
                                    child: Text("HSD: ${item.expireDate} ",
                                        style: TextStyle(
                                            fontSize: 13.sp,
                                            fontWeight: FontWeight.w500,
                                            color: Colors.grey)),
                                  )
                                ],
                              ),
                              Visibility(
                                visible: item.partnerGiftId != null && item.partnerTransactionId != null,
                                child: Center(
                                  child: TextButton(
                                      onPressed: () {
                                        String? giftId = item.partnerGiftId;
                                        String? transactionId = item.partnerTransactionId;
                                        if (giftId == null || transactionId == null) {
                                          return;
                                        }
                                        PopupController.showPopupDetail(
                                          giftId: giftId,
                                          transactionId: transactionId,
                                        );
                                      },
                                      child: Container(
                                        alignment: Alignment.center,
                                        width: double.infinity,
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 15, vertical: 6),
                                        decoration: BoxDecoration(
                                            border: Border.all(
                                                color:
                                                    AppColor.textViewDetailBonus),
                                            borderRadius:
                                                BorderRadius.circular(50)),
                                        child: Text(localizations.view_detail,
                                            style: TextStyle(
                                                color: AppColor.textViewDetailBonus,
                                                fontWeight: FontWeight.bold,
                                                fontSize: 14.sp)),
                                      )),
                                ),
                              )
                            ],
                          )),
                    ]),
              ),
            );
          },
        );
      },
    );
  }

  @override
  bool get wantKeepAlive => true;
}
