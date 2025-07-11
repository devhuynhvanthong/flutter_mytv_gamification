import 'dart:async';

import 'package:b2c_mytv_gamification_flutter/l10n/generated/app_localizations.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/controller/game_controller.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/controller/popup_controller.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/data/app_assets.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/enum/enum_popup_success_game.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/model/ctkm_present_map/ctkm_present_map.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/model/mini_game/mini_game.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/style/app_color.dart';
import 'package:b2c_mytv_gamification_flutter/screens/home/app_bar.dart';
import 'package:b2c_mytv_gamification_flutter/state_management/home_state/home_bloc.dart';
import 'package:b2c_mytv_gamification_flutter/state_management/home_state/home_event.dart';
import 'package:b2c_mytv_gamification_flutter/state_management/home_state/home_state.dart';
import 'package:b2c_mytv_gamification_flutter/widget/background_screen/background_screen.dart';
import 'package:b2c_mytv_gamification_flutter/widget/empty/empty_widget.dart';
import 'package:b2c_mytv_gamification_flutter/widget/footer_navigation_widget.dart/footer_navigation_widget.dart';
import 'package:b2c_mytv_gamification_flutter/widget/lucky_wheel/lucky_wheel_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get_it/get_it.dart';

import 'footer_turn.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<StatefulWidget> createState() {
    return _HomeScreenState();
  }
}

class _HomeScreenState extends State<HomeScreen>
    with AutomaticKeepAliveClientMixin {
  final GameController _gameController = GetIt.instance.get<GameController>();

  Timer? _initShow;
  final ValueNotifier<double> _alphaSpinning = ValueNotifier(0);

  @override
  void initState() {
    super.initState();
    _initShow = Timer.periodic(Duration(microseconds: 100), (timer) {
      if (mounted) {
        _alphaSpinning.value = timer.tick / 1000;
        if (timer.tick >= 1000) {
          _initShow?.cancel();
        }
      }
    });
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      context.read<HomeBloc>().add(InitDataHomeEvent());
    });
  }

  @override
  void dispose() {
    _alphaSpinning.dispose();
    _initShow?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    AppLocalizations localizations = AppLocalizations.of(context)!;

    return MultiBlocListener(
      listeners: [
        BlocListener<HomeBloc, HomeState>(
          listenWhen: (previous, current) =>
              previous.miniGame?.popupTimes != current.miniGame?.popupTimes,
          listener: (context, state) {
            if ((state.miniGame?.popupTimes ?? 0) > 0) {
              PopupController.showPopupSuccessGame(
                  type: EnumPopupSuccessGame.addTurnFirstDay);
            }
          },
        ),
      ],
      child: PopScope(
        canPop: false,
        child: BackgroundScreen(
          child: Stack(children: [
            Image.asset(AppAssets.imgBackgroundGame2,
                width: double.infinity, height: 0.85.sh, fit: BoxFit.cover),
            SafeArea(
                child: Column(children: [
              Expanded(
                  child: Column(spacing: 0.032.sh, children: [
                Padding(
                  padding: EdgeInsets.all(0.04.sw),
                  child: Column(
                    spacing: 0.032.sh,
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      BlocSelector<HomeBloc, HomeState, MiniGame?>(
                          selector: (state) => state.miniGame,
                          builder: (BuildContext context, state) {

                            return Padding(
                              padding: EdgeInsets.symmetric(horizontal: 0.02.sw),
                              child: AppBarHome(
                                  count: (state?.remainTimes ?? 0),
                                  onBack: () {
                                    _gameController.pushCloseGame();
                                  }),
                            );
                          }),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 0.1.sw),
                        child: Image.asset(AppAssets.icTurnLogo),
                      )
                    ],
                  ),
                ),
                Expanded(
                    child: Column(
                  spacing: 20,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      flex: 75,
                      child: LayoutBuilder(
                        builder:
                            (BuildContext context, BoxConstraints constraints) {
                          final paddingSize = constraints.maxHeight * 0.045;
                          final paddingSize2 = paddingSize * 0.4;
                          return Padding(
                              padding: EdgeInsets.symmetric(horizontal: 0.055.sw),
                              child: BlocSelector<HomeBloc, HomeState, MiniGame?>(
                                  selector: (HomeState state) => state.miniGame,
                                  builder: (BuildContext blocContext,
                                      MiniGame? state) {
                                    List<CtkmPresentMap> rewards =
                                        state?.ctkmPresentMap ?? [];
                                    return Visibility(
                                      visible: rewards.isNotEmpty == true,
                                      replacement: Container(
                                          alignment: Alignment.center,
                                          decoration: BoxDecoration(
                                            shape: BoxShape.circle,
                                            gradient: LinearGradient(
                                              begin: Alignment.topCenter,
                                              end: Alignment.bottomCenter,
                                              colors: [
                                                AppColor.luckyWheelTop,
                                                AppColor.luckyWheelTop1,
                                                AppColor.luckyWheelTop2,
                                                AppColor.luckyWheelBottom1,
                                                AppColor.luckyWheelBottom2,
                                                AppColor.luckyWheelBottom
                                              ],
                                            ),
                                          ),
                                          child: Padding(
                                              padding:
                                                  EdgeInsets.all(paddingSize),
                                              child: Container(
                                                  width: double.infinity,
                                                  height: double.infinity,
                                                  decoration: BoxDecoration(
                                                      shape: BoxShape.circle,
                                                      border: Border.all(
                                                          color: AppColor
                                                              .luckyWheelBottom,
                                                          width: paddingSize2)),
                                                  child: Container(
                                                      padding: EdgeInsets.all(
                                                          (paddingSize2 * 2) +
                                                              (paddingSize * 2)),
                                                      width: double.infinity,
                                                      height: double.infinity,
                                                      decoration: BoxDecoration(
                                                          shape: BoxShape.circle,
                                                          border: Border.all(
                                                              color: Colors.red,
                                                              width:
                                                                  paddingSize2)),
                                                      child: SizedBox(
                                                        width:
                                                            constraints.maxWidth *
                                                                0.6,
                                                        child: EmptyWidget(
                                                            title: localizations
                                                                .validate_wheel_empty,
                                                            subTitle: localizations
                                                                .validate_wheel_description_empty),
                                                      ))))),
                                      child: ValueListenableBuilder(
                                          valueListenable: _alphaSpinning,
                                          builder: (_, alpha, __) {
                                            return AnimatedScale(
                                              scale: alpha,
                                              duration:
                                                  Duration(milliseconds: 500),
                                              curve: Curves.easeInOut,
                                              child: LuckyWheelWidget(
                                                  rewards: rewards,
                                                  onStartSpinWheel: () {
                                                    blocContext
                                                        .read<HomeBloc>()
                                                        .add(SpinWheel());
                                                  },
                                                  onSuccess: () {
                                                    context
                                                        .read<HomeBloc>()
                                                        .add(ResetSpinWheel());
                                                  }),
                                            );
                                          }),
                                    );
                                  }));
                        },
                      ),
                    ),
                    Expanded(flex: 25, child: FooterTurnHome()),
                  ],
                ))
              ])),
              BlocSelector<HomeBloc, HomeState, int?>(
                  selector: (HomeState state) => state.miniGame?.remainTimes,
                  builder: (BuildContext context, int? state) {
                    return FooterNavigationWidget(remainTimes: state ?? 0);
                  })
            ]))
          ]),
        ),
      ),
    );
  }

  @override
  bool get wantKeepAlive => true;
}
