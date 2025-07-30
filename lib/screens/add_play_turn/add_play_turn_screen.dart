import 'dart:math';

import 'package:b2c_mytv_gamification_flutter/common_widget/button/submit_button_widget.dart';
import 'package:b2c_mytv_gamification_flutter/common_widget/loading/loading_widget.dart';
import 'package:b2c_mytv_gamification_flutter/l10n/generated/app_localizations.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/controller/game_controller.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/data/app_assets.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/enum/enum_mission_code.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/model/mini_game/mission_item/mission_item.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/style/app_color.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/style/app_theme.dart';
import 'package:b2c_mytv_gamification_flutter/screens/home/app_bar.dart';
import 'package:b2c_mytv_gamification_flutter/state_management/mission_state/mission_bloc.dart';
import 'package:b2c_mytv_gamification_flutter/state_management/mission_state/mission_event.dart';
import 'package:b2c_mytv_gamification_flutter/state_management/mission_state/mission_state.dart';
import 'package:b2c_mytv_gamification_flutter/widget/background_detail/background_detail.dart';
import 'package:b2c_mytv_gamification_flutter/widget/background_screen/background_screen.dart';
import 'package:b2c_mytv_gamification_flutter/widget/button_empty/button_empty.dart';
import 'package:b2c_mytv_gamification_flutter/widget/empty/empty_widget.dart';
import 'package:b2c_mytv_gamification_flutter/widget/top_header_detail/top_header_detail.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get_it/get_it.dart';
import 'package:google_fonts/google_fonts.dart';

class AddPlayTurnScreen extends StatefulWidget {
  const AddPlayTurnScreen({super.key});

  @override
  State<StatefulWidget> createState() {
    return _AddPlayTurnScreenState();
  }
}

class _AddPlayTurnScreenState extends State<AddPlayTurnScreen>
    with AutomaticKeepAliveClientMixin {
  final GameController _gameController = GetIt.instance.get<GameController>();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      context.read<MissionBloc>().add(FetchMissionList());
    });
  }

  void pushEventNative(MissionItem item) {
    switch (item.getCode()) {
      case EnumMissionCode.video:
        _gameController.pushMissionMovie();
        break;
      case EnumMissionCode.television:
        _gameController.pushMissionTelevision();
        break;
      case EnumMissionCode.evaluate:
        Navigator.pop(context);
        _gameController.pushMissionEvaluate();
        break;
      default:
        _gameController.pushMissionPackage();
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    AppLocalizations localizations = AppLocalizations.of(context)!;

    return BlocBuilder<MissionBloc, MissionState>(
        builder: (BuildContext context, state) {
      List<MissionItem>? missions = state.mission?.listMission;
      return PopScope(
        child: BackgroundScreen(
          child: SafeArea(
            child: Column(spacing: 0.02.sh, children: [
              Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: 0.06.sw, vertical: 0.01.sh),
                child: AppBarHome(
                    count: state.mission?.remainTimes ?? 0,
                    onBack: () {
                      Navigator.pop(context);
                    }),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 0.1.sw),
                child: Column(spacing: 7, children: [
                  Text(localizations.mission_top_title,
                      textAlign: TextAlign.center,
                      style: GoogleFonts.dancingScript(
                          color: AppColor.primary,
                          fontSize: 27.sp,
                          fontWeight: FontWeight.w700)),
                  Text(
                    localizations.mission_top_description,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        color: AppColor.primary,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.bold),
                  ),
                ]),
              ),
              Expanded(
                child: BackgroundDetail(
                    isScrollable: missions?.isNotEmpty ?? false,
                    headers: TopHeaderDetail(title: localizations.my_mission),
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                          horizontal: 0.045.sw, vertical: 0.015.sh),
                      child: LayoutBuilder(
                        builder:
                            (BuildContext context, BoxConstraints constraints) {
                          if (missions == null) {
                            return Container(
                                height: constraints.maxHeight,
                                alignment: Alignment.center,
                                child: LoadingProgressIndicator(
                                    isBackground: false));
                          }
                          if (missions.isEmpty) {
                            return EmptyWidget(
                                title: localizations.validate_mission_empty,
                                subTitle: localizations
                                    .validate_mission_description_empty);
                          }
                          if (missions.isEmpty) {
                            return Container(
                              height: constraints.maxHeight,
                              alignment: Alignment.center,
                              child: Column(
                                spacing: 15,
                                mainAxisSize: MainAxisSize.min,
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  EmptyWidget(
                                      title:
                                          localizations.text_title_empty_bonus,
                                      subTitle: localizations
                                          .text_subtitle_empty_bonus),
                                  ButtonEmptyWidget(
                                    text: localizations.text_button_empty_bonus,
                                    onTap: () => Navigator.pop(context),
                                  )
                                ],
                              ),
                            );
                          }

                          return ListView.separated(
                            physics: const NeverScrollableScrollPhysics(),
                            shrinkWrap: true,
                            separatorBuilder: (_, __) =>
                                const SizedBox(height: 10),
                            itemCount: missions.length,
                            itemBuilder: (_, index) {
                              MissionItem mission = missions[index];

                              String iconMission;
                              switch (mission.getCode()) {
                                case EnumMissionCode.video:
                                  iconMission = AppAssets.icMovieMission;
                                  break;
                                case EnumMissionCode.television:
                                  iconMission = AppAssets.icTelevisionMission;
                                  break;
                                case EnumMissionCode.package:
                                  iconMission = AppAssets.icBuyPackageMission;
                                  break;
                                default:
                                  iconMission = AppAssets.icEvaluateMission;
                                  break;
                              }
                              bool isDoneButtonPerform = false;
                              int limitDay = mission.limitDay ?? 0;
                              if (limitDay > 0) {
                                isDoneButtonPerform =
                                    (mission.turnCompleted ?? 0) >= limitDay;
                              }

                              String titleVideoTurn =
                                  "${mission.progessCompleted ?? 0}/${mission.progressTotal ?? 0}";

                              Color colorTextProcess = AppColor.textTurnMission;
                              if ((mission.progessCompleted ?? 0) > 1) {
                                colorTextProcess = Colors.white;
                              }
                              return Container(
                                  decoration: BoxDecoration(
                                    color: AppColor.backgroundMissionItem,
                                    borderRadius: BorderRadius.circular(
                                        AppTheme.radiusDefault),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.all(10),
                                    child: Row(
                                        spacing: 0.025.sw,
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Image.asset(iconMission,
                                              fit: BoxFit.cover,
                                              width: 0.10.sw),
                                          Expanded(
                                              child: Column(
                                            spacing: 6,
                                            mainAxisAlignment:
                                                MainAxisAlignment.start,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              _turnCount(
                                                  context,
                                                  int.tryParse(mission
                                                              .numTurnReceive ??
                                                          "0") ??
                                                      0),
                                              Text(mission.title ?? "",
                                                  style: TextStyle(
                                                      fontSize: 14.sp,
                                                      fontWeight:
                                                          FontWeight.bold)),
                                              Text(mission.description ?? "",
                                                  style: TextStyle(
                                                      fontSize: 12.sp)),
                                              Visibility(
                                                  visible: mission.getCode() ==
                                                      EnumMissionCode.video,
                                                  child: SizedBox(
                                                    width: double.infinity,
                                                    child: Container(
                                                      width: double.infinity,
                                                      decoration: BoxDecoration(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(50),
                                                          color: AppColor
                                                              .onProcessMax),
                                                      alignment:
                                                          Alignment.centerLeft,
                                                      child: Stack(
                                                        children: [
                                                          LayoutBuilder(
                                                            builder: (BuildContext
                                                                    context,
                                                                BoxConstraints
                                                                    constraints) {
                                                              double
                                                                  percentMax =
                                                                  constraints
                                                                          .maxWidth /
                                                                      (mission.progressTotal ??
                                                                          1);
                                                              double percent =
                                                                  percentMax *
                                                                      (mission.progessCompleted ??
                                                                          0);
                                                              return Container(
                                                                width: min(
                                                                    percent,
                                                                    constraints
                                                                        .maxWidth),
                                                                decoration: BoxDecoration(
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            50),
                                                                    color: AppColor
                                                                        .onProcessComplete),
                                                                alignment:
                                                                    Alignment
                                                                        .center,
                                                                child: Padding(
                                                                  padding:
                                                                      const EdgeInsets
                                                                          .all(
                                                                          2),
                                                                  child: Text(
                                                                      "",
                                                                      style: TextStyle(
                                                                          color: Colors
                                                                              .transparent,
                                                                          fontSize: 11
                                                                              .sp,
                                                                          fontWeight:
                                                                              FontWeight.w600)),
                                                                ),
                                                              );
                                                            },
                                                          ),
                                                          Padding(
                                                            padding:
                                                                const EdgeInsets
                                                                    .all(2),
                                                            child: Center(
                                                              child: Text(
                                                                  titleVideoTurn,
                                                                  style: TextStyle(
                                                                      color:
                                                                          colorTextProcess,
                                                                      fontSize:
                                                                          11.sp,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w600)),
                                                            ),
                                                          )
                                                        ],
                                                      ),
                                                    ),
                                                  )),
                                              Visibility(
                                                visible: isDoneButtonPerform,
                                                child: Text(
                                                    localizations.back_tomorrow,
                                                    style: TextStyle(
                                                        fontSize: 10.sp,
                                                        color: Colors.red,
                                                        fontWeight:
                                                            FontWeight.w600)),
                                              ),
                                            ],
                                          )),
                                          isDoneButtonPerform
                                              ? SubmitButton(localizations.done,
                                                  isWrap: true,
                                                  backgroundColor: AppColor
                                                      .onTextTurnDoneMission,
                                                  fontSize: 12.sp)
                                              : SubmitButton(
                                                  localizations.perform,
                                                  isWrap: true,
                                                  fontSize: 12.sp, onClick: () {
                                                  pushEventNative(mission);
                                                })
                                        ]),
                                  ));
                            },
                          );
                        },
                      ),
                    )),
              )
            ]),
          ),
        ),
      );
    });
  }

  @override
  bool get wantKeepAlive => true;
}

Widget _turnCount(BuildContext context, int? count) {
  AppLocalizations localizations = AppLocalizations.of(context)!;

  return IntrinsicWidth(
    child: Container(
      alignment: Alignment.center,
      decoration: BoxDecoration(
          color: AppColor.onTextTurnMission,
          borderRadius: BorderRadius.circular(50)),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 10),
        child: Text("+${localizations.count_turn(count?.toString() ?? "X")}",
            style: TextStyle(
                color: AppColor.textTurnMission,
                fontSize: 13.sp,
                fontWeight: FontWeight.bold)),
      ),
    ),
  );
}
