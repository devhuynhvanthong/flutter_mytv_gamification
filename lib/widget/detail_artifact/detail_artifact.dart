import 'package:b2c_mytv_gamification_flutter/common_widget/image/image_network.dart';
import 'package:b2c_mytv_gamification_flutter/common_widget/loading/loading_widget.dart';
import 'package:b2c_mytv_gamification_flutter/l10n/generated/app_localizations.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/controller/app_controller.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/controller/game_controller.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/data/app_assets.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/model/artifact_detail/artifact_detail.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/style/app_color.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/style/app_theme.dart';
import 'package:b2c_mytv_gamification_flutter/state_management/detail_artifact_state/detail_artifact_bloc.dart';
import 'package:b2c_mytv_gamification_flutter/state_management/detail_artifact_state/detail_artifact_event.dart';
import 'package:b2c_mytv_gamification_flutter/state_management/detail_artifact_state/detail_artifact_state.dart';
import 'package:b2c_mytv_gamification_flutter/widget/background_detail/background_detail.dart';
import 'package:b2c_mytv_gamification_flutter/widget/button_back/button_back.dart';
import 'package:b2c_mytv_gamification_flutter/widget/button_empty/button_empty.dart';
import 'package:b2c_mytv_gamification_flutter/widget/top_header_detail/top_header_detail.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_widget_from_html_core/flutter_widget_from_html_core.dart';

class DetailArtifactWidget extends StatefulWidget {
  const DetailArtifactWidget(
      {super.key, required this.giftId, required this.transactionId});

  final String giftId;
  final String transactionId;

  @override
  State<StatefulWidget> createState() {
    return _DetailArtifactWidget();
  }
}

class _DetailArtifactWidget extends State<DetailArtifactWidget> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      String giftId = widget.giftId;
      String transactionId = widget.transactionId;
      context.read<DetailArtifactBloc>().add(
          FetchArtifactDetail(giftId: giftId, transactionId: transactionId));
    });
  }

  final ScrollController _scrollController = ScrollController();
  final GameController _gameController = GameController();

  @override
  void dispose() {
    super.dispose();
    _scrollController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    AppLocalizations localizations = AppLocalizations.of(context)!;

    return BlocBuilder<DetailArtifactBloc, DetailArtifactState>(
      builder: (BuildContext context, state) {
        ArtifactDetail? detail = state.artifactDetail;
        return Column(
          spacing: 0.035.sh,
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Align(
              alignment: Alignment.topLeft,
              child: Padding(
                padding: const EdgeInsets.only(left: 20, top: 16),
                child: ButtonBackWidget(onBack: () {
                  Navigator.pop(context);
                }),
              ),
            ),
            Expanded(
              child: BackgroundDetail(
                  isScrollable: false,
                  headers: TopHeaderDetail(title: localizations.detail),
                  child: LayoutBuilder(
                    builder:
                        (BuildContext context, BoxConstraints constraints) {
                      if (detail == null) {
                        return Container(
                            height: constraints.maxHeight,
                            alignment: Alignment.center,
                            child:
                            LoadingProgressIndicator(isBackground: false));
                      }

                      return Transform.translate(
                        offset: Offset(0, -0.035.sh),
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 0.05.sw),
                          child: Stack(
                            alignment: Alignment.topCenter,
                            children: [
                              Image.asset(AppAssets.imgPolygonPopup,
                                  fit: BoxFit.fitHeight, height: 0.35.sh),
                              Padding(
                                padding: EdgeInsets.only(
                                    top: (0.35.sh - 0.15.sh) / 2),
                                child: Column(
                                  spacing: 15,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                                  children: [
                                    ImageNetwork(
                                        height: 0.15.sh,
                                        isShimmer: false,
                                        detail.presentIconSmall.toString(),
                                        fit: BoxFit.contain),
                                    Visibility(
                                        visible: detail.isArtifact(),
                                        child: Transform.translate(
                                          offset: Offset(0, -0.045.sh),
                                          child: Container(
                                            decoration: BoxDecoration(
                                                color: AppColor
                                                    .backgroundDescNotifyArtifactDetail,
                                                borderRadius:
                                                BorderRadius.circular(
                                                    AppTheme
                                                        .radiusDefault)),
                                            padding: EdgeInsets.symmetric(
                                                horizontal: 0.05.sw,
                                                vertical: 0.05.sw),
                                            child: Row(
                                              spacing: 15,
                                              mainAxisSize: MainAxisSize.min,
                                              mainAxisAlignment:
                                              MainAxisAlignment.start,
                                              crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                              children: [
                                                Image.asset(
                                                    AppAssets.icHourglass,
                                                    width: 0.1.sw,
                                                    height: 0.1.sw,
                                                    fit: BoxFit.cover),
                                                Expanded(
                                                  child: Text(
                                                    localizations
                                                        .desc_notify_artifact_detail,
                                                    style: TextStyle(
                                                        fontSize: 13.sp,
                                                        color: Colors.white),
                                                  ),
                                                )
                                              ],
                                            ),
                                          ),
                                        )),
                                    Expanded(
                                      child: Container(
                                        decoration: BoxDecoration(
                                            color: AppColor
                                                .backgroundDescHtmlArtifactDetail,
                                            borderRadius: BorderRadius.circular(
                                                AppTheme.radiusDefault)),
                                        padding: EdgeInsets.symmetric(
                                            vertical: AppTheme.radiusDefault),
                                        child: Scrollbar(
                                          controller: _scrollController,
                                          thumbVisibility: true,
                                          trackVisibility: true,
                                          notificationPredicate: (_) => true,
                                          child: Padding(
                                            padding: EdgeInsets.all(0.05.sw),
                                            child: SingleChildScrollView(
                                              controller: _scrollController,
                                              child: Column(
                                                spacing: 10,
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  _dataEVoucher(
                                                      context, detail),
                                                  HtmlWidget(
                                                    detail.description
                                                        .toString(),
                                                    textStyle: TextStyle(
                                                        color: Colors.white),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    Visibility(
                                        visible: detail.isGrab(),
                                        child: ButtonEmptyWidget(
                                            isFullWidth: true,
                                            onTap: () {
                                              _gameController.pushGoToGrab(
                                                  detail.voucher?.voucherCode ??
                                                      "");
                                            },
                                            text: localizations.use))
                                  ],
                                ),
                              )
                            ],
                          ),
                        ),
                      );
                    },
                  )),
            )
          ],
        );
      },
    );
  }

  Widget _dataEVoucher(BuildContext context, ArtifactDetail detail) {
    AppLocalizations localizations = AppLocalizations.of(context)!;
    return Column(
      spacing: 10,
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          detail.presentName.toString(),
          style: TextStyle(
              color: Colors.white,
              fontSize: 18.sp,
              fontWeight: FontWeight.bold),
        ),
        Visibility(
          visible: detail.expireDate != null,
          child: Text(
            localizations.shelf_life(detail.expireDate.toString()),
            style: TextStyle(
                color: Colors.white,
                fontSize: 12.sp,
                fontStyle: FontStyle.italic,
                fontWeight: FontWeight.bold),
          ),
        ),
        Visibility(
          visible: detail.isCGV() || detail.isMyTV(),
          child: Container(
            decoration: BoxDecoration(
                color: AppColor.backgroundDataEVoucher,
                borderRadius: BorderRadius.circular(AppTheme.radiusDefault)),
            padding: EdgeInsets.all(0.05.sw),
            child: Visibility(
              visible: detail.isCGV(),
              replacement: _itemDataEVoucher(
                  context: context,
                  title: localizations.pin_code,
                  value: detail.voucher?.pinCode),
              child: Column(
                spacing: 10,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Column(
                    children: [
                      _itemDataEVoucher(
                          context: context,
                          title: localizations.ticket_number,
                          value: detail.voucher?.voucherCode),
                      _itemDataEVoucher(
                          context: context,
                          title: localizations.ticket_code,
                          value: detail.voucher?.pinCode),
                    ],
                  ),
                ],
              ),
            ),
          ),
        )
      ],
    );
  }

  Widget _itemDataEVoucher(
      {required BuildContext context, required String title, String? value}) {
    AppLocalizations localizations = AppLocalizations.of(context)!;
    return Row(
        spacing: 10,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: TextStyle(color: Colors.white, fontSize: 15.sp)),
          Expanded(
            child: Text(value ?? "_",
                textAlign: TextAlign.end,
                style:
                TextStyle(color: AppColor.textPinVoucher, fontSize: 13.sp)),
          ),
          InkWell(
              onTap: () {
                if (value?.trim().isNotEmpty != null) {
                  Clipboard.setData(ClipboardData(text: value.toString()));
                  AppController.showToast(
                      localizations.copied_to_clipboard(value.toString()));
                }
              },
              child: Image.asset(AppAssets.icCopy, width: 20, height: 20))
        ]);
  }
}
