import 'dart:ui' as ui;

import 'package:b2c_mytv_gamification_flutter/common_widget/button/submit_button_widget.dart';
import 'package:b2c_mytv_gamification_flutter/common_widget/image/image_network.dart';
import 'package:b2c_mytv_gamification_flutter/common_widget/text/text_game.dart';
import 'package:b2c_mytv_gamification_flutter/l10n/generated/app_localizations.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/controller/popup_controller.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/data/app_assets.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/data/data_store.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/enum/enum_popup_success_game.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/model/spin_wheel_result/spin_wheel_result.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/style/app_color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get_it/get_it.dart';

class PopupSuccessGame extends StatefulWidget {
  const PopupSuccessGame(
      {super.key,
      required this.type,
      this.onDismiss,
      this.spinWheelResult,
      this.logo});

  final EnumPopupSuccessGame type;
  final SpinWheelResult? spinWheelResult;
  final ui.Image? logo;
  final VoidCallback? onDismiss;

  @override
  State<StatefulWidget> createState() {
    return _PopupSuccessGame();
  }
}

final _keyPopupHeader = GlobalKey(debugLabel: "header");
final _keyPopupContent = GlobalKey(debugLabel: "popup");

class _PopupSuccessGame extends State<PopupSuccessGame> {
  double _headerTop = 0;
  double _contentTop = 0;
  Widget _content = SizedBox.shrink();

  void _dismiss() {
    widget.onDismiss?.call();
    Navigator.pop(context);
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final renderBoxHeader =
          _keyPopupHeader.currentContext?.findRenderObject() as RenderBox?;

      final renderBoxContent =
          _keyPopupContent.currentContext?.findRenderObject() as RenderBox?;

      if (renderBoxHeader != null && renderBoxContent != null) {
        final headerHeight = renderBoxHeader.size.height;

        setState(() {
          _headerTop = renderBoxHeader.localToGlobal(Offset.zero).dy +
              (headerHeight / 2);

          _contentTop = renderBoxContent.localToGlobal(Offset.zero).dy;
        });
      }

      switch (widget.type) {
        case EnumPopupSuccessGame.addTurnFirstDay:
          DataStorage dataStorage = GetIt.instance.get<DataStorage>();

          int countTurnFirstDay = dataStorage.miniGame.popupTimes ?? 0;
          _content = _addTurnFirstDay(context, countTurnFirstDay, _dismiss);
          break;
        case EnumPopupSuccessGame.artifact:
          SpinWheelResult? spin = widget.spinWheelResult;
          if (spin != null) {
            _content = _artifact(context, spin);
          }
          break;
        case EnumPopupSuccessGame.turnEnds:
          _content = _turnEnd(context, _dismiss);
          break;
        default:
          _content = _wishGoodLucky(context, _dismiss);
          break;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    double ratioHeaderHeight = 2.4;
    double paddingTopHeader = (MediaQuery.of(context).size.width - 0.07.sw) *
        (1 / ratioHeaderHeight) /
        1.8;

    return Container(
      alignment: Alignment.topCenter,
      width: double.infinity,
      height: double.infinity,
      child: Stack(
        children: [
          Align(
            alignment: Alignment.center,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 0.07.sw),
              child: _backgroundPopup(
                context: context,
                type: widget.type,
                onDismiss: _dismiss,
                contentTop: _contentTop,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 15),
                  child: _content,
                ),
              ),
            ),
          ),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            bottom: _headerTop + (paddingTopHeader * 2.2),
            child: Image.asset(
              AppAssets.imgHeaderStarPopup,
              fit: BoxFit.cover,
            ),
          ),
        ],
      ),
    );
  }
}

Widget _backgroundPopup(
    {required BuildContext context,
    required EnumPopupSuccessGame type,
    required Widget child,
    required onDismiss,
    required double contentTop}) {
  double widthHeader = 1.sw;
  final renderBox =
      _keyPopupHeader.currentContext?.findRenderObject() as RenderBox?;
  if (renderBox != null) {
    widthHeader = renderBox.size.width / 6.8;
  }

  double ratioHeaderHeight = 2.4;
  double paddingTopHeader = (MediaQuery.of(context).size.width - 0.07.sw) *
      (1 / ratioHeaderHeight) /
      1.8;

  return IntrinsicHeight(
    child: Stack(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: widthHeader),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                key: _keyPopupContent,
                alignment: Alignment.center,
                width: double.infinity,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomRight,
                    colors: [
                      AppColor.popupSuccessTop,
                      AppColor.popupSuccessBottom,
                    ],
                  ),
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(15.r),
                    bottomRight: Radius.circular(15.r),
                  ),
                ),
                child: Stack(
                  children: [
                    Padding(
                      padding: EdgeInsets.only(
                          left: 3,
                          right: 3,
                          top: paddingTopHeader / 1.3,
                          bottom: 15),
                      child: Center(
                        child: Image.asset(
                          AppAssets.imgPolygonPopup,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(
                          left: 3,
                          right: 3,
                          top: paddingTopHeader / 1.3,
                          bottom: 15),
                      child: child,
                    )
                  ],
                ),
              ),
              Visibility(
                visible: type != EnumPopupSuccessGame.addTurnFirstDay,
                child: Padding(
                  padding: const EdgeInsets.only(top: 15),
                  child: IconButton(
                      onPressed: onDismiss,
                      icon: Icon(Icons.cancel_outlined,
                          size: 0.1.sw, color: Colors.white)),
                ),
              )
            ],
          ),
        ),
        SizedBox(
          child: Transform.translate(
            offset: Offset(0, -paddingTopHeader),
            child: Align(
              alignment: Alignment.topCenter,
              child: AspectRatio(
                aspectRatio: 2.4,
                child: SizedBox(
                  child: Image.asset(AppAssets.icHeaderPopup,
                      key: _keyPopupHeader, fit: BoxFit.fitWidth),
                ),
              ),
            ),
          ),
        ),
      ],
    ),
  );
}

Widget _addTurnFirstDay(
    BuildContext context, int countTurn, VoidCallback onDismiss) {
  AppLocalizations localizations = AppLocalizations.of(context)!;

  return SizedBox(
    width: double.infinity,
    child: Column(
      spacing: 10,
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        TextGameWidget(
          localizations.validate_congratulations_received,
          fontWeight: FontWeight.bold,
          fontSize: 25.sp,
        ),
        Row(
          spacing: 3,
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            TextGameWidget(
              "+$countTurn",
              fontWeight: FontWeight.bold,
              fontSize: 60.sp,
            ),
            Padding(
              padding: EdgeInsets.only(bottom: 18.sp),
              child: TextGameWidget(
                localizations.play_turn,
                fontSize: 20.sp,
              ),
            )
          ],
        ),
        Text(
          localizations.description_first_play_turn,
          style: TextStyle(color: AppColor.textPopupSuccess),
          textAlign: TextAlign.center,
        ),
        SubmitButton(localizations.play_now, onClick: onDismiss)
      ],
    ),
  );
}

Widget _turnEnd(BuildContext context, VoidCallback onDismiss) {
  AppLocalizations localizations = AppLocalizations.of(context)!;

  return SizedBox(
    width: double.infinity,
    child: Column(
      spacing: 10,
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        TextGameWidget(
          localizations.turn_ends,
          fontWeight: FontWeight.bold,
          fontSize: 25.sp,
        ),
        Image.asset(
          AppAssets.icWheel,
          height: 0.11.sh,
          fit: BoxFit.cover,
        ),
        Text(
          localizations.description_first_play_turn,
          style: TextStyle(color: AppColor.textPopupSuccess),
          textAlign: TextAlign.center,
        ),
        SubmitButton(localizations.text_button_empty_history,
            onClick: onDismiss)
      ],
    ),
  );
}

Widget _wishGoodLucky(BuildContext context, VoidCallback onDismiss) {
  AppLocalizations localizations = AppLocalizations.of(context)!;
  double widthIcon = MediaQuery.of(context).size.width * 0.35;
  return Padding(
    padding: const EdgeInsets.only(top: 15),
    child: SizedBox(
      width: double.infinity,
      child: Column(
        spacing: 13,
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          TextGameWidget(
            localizations.good_luck,
            fontWeight: FontWeight.bold,
            fontSize: 25.sp,
          ),
          Image.asset(
            AppAssets.icSmile,
            width: widthIcon,
            height: widthIcon,
            fit: BoxFit.cover,
          ),
          SubmitButton(localizations.play_now, onClick: onDismiss)
        ],
      ),
    ),
  );
}

Widget _artifact(BuildContext context, SpinWheelResult spin) {
  AppLocalizations localizations = AppLocalizations.of(context)!;

  return SizedBox(
    width: double.infinity,
    child: Column(
      spacing: 10,
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        TextGameWidget(
          localizations.validate_congratulations_received,
          fontWeight: FontWeight.bold,
          fontSize: 25.sp,
        ),
        ImageNetwork(
          spin.image,
          height: 0.11.sh,
          fit: BoxFit.contain,
        ),
        Text(
          spin.name ?? "",
          style: TextStyle(color: AppColor.textPopupSuccess),
          textAlign: TextAlign.center,
        ),
        Visibility(
          visible: !spin.isAddTurn(),
          child: SubmitButton(localizations.view_detail, onClick: () {
            String? giftId = spin.giftId;
            String? transactionId = spin.transactionId;
            if (giftId == null || transactionId == null) {
              return Navigator.pop(context);
            }
            PopupController.showPopupDetail(
                giftId: giftId,
                transactionId: transactionId);
          }),
        )
      ],
    ),
  );
}
