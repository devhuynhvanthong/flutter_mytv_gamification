import 'dart:async';
import 'dart:developer';
import 'dart:math' hide log;
import 'dart:ui' as ui;

import 'package:b2c_mytv_gamification_flutter/l10n/generated/app_localizations.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/controller/popup_controller.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/data/app_assets.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/data/data_store.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/enum/enum_popup_success_game.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/enum/enum_type_reward.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/model/ctkm_present_map/ctkm_present_map.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/model/spin_wheel_result/spin_wheel_result.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/style/app_color.dart';
import 'package:b2c_mytv_gamification_flutter/state_management/home_state/home_bloc.dart';
import 'package:b2c_mytv_gamification_flutter/state_management/home_state/home_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';

import 'wheel_painter.dart';

class LuckyWheelWidget extends StatefulWidget {
  const LuckyWheelWidget(
      {super.key,
      required this.rewards,
      required this.onSuccess,
      required this.onStartSpinWheel});

  final List<CtkmPresentMap> rewards;
  final VoidCallback onSuccess;
  final VoidCallback onStartSpinWheel;

  @override
  State<StatefulWidget> createState() {
    return _LuckyWheelWidgetState();
  }
}

class _LuckyWheelWidgetState extends State<LuckyWheelWidget>
    with SingleTickerProviderStateMixin, AutomaticKeepAliveClientMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  final ValueNotifier<double> _angle = ValueNotifier(0);
  final _dataStorage = GetIt.instance.get<DataStorage>();
  late final List<ui.Image> _prizeImages = _dataStorage.prizeImages ?? [];

  double get rateItem => 2 * pi / widget.rewards.length;

  double get errorRate => rateItem / 2.5;

  double get fistRotate => (pi / 2);
  final double speedDefault = 0.23;

  bool _isResultReceived = false;
  int _targetIndex = -1;
  Timer? _spinningTimer;
  SpinWheelResult? _spinWheelResult;

  void showPopupSuccessGame() {
    EnumPopupSuccessGame type = EnumPopupSuccessGame.wishYouLuck;

    final itemSelected = widget.rewards[_targetIndex];
    if (itemSelected.getRewardType() != EnumTypeReward.wish) {
      type = EnumPopupSuccessGame.artifact;
    }

    PopupController.showPopupSuccessGame(
        type: type,
        spinWheelResult: _spinWheelResult,
        onDismiss: () {
          _targetIndex = -1;
          _spinWheelResult = null;
          widget.onSuccess();
        });
  }

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 7),
    );

    _animation = Tween<double>(begin: 0, end: 0).animate(_controller)
      ..addListener(() {
        if (_controller.isAnimating) {
          _angle.value = _animation.value;
        }
      })
      ..addStatusListener((status) {
        if (status == AnimationStatus.completed) {
          _isResultReceived = false;
          double angleResult = _targetIndex * rateItem;
          _angle.value = -angleResult;
          Future.delayed(const Duration(milliseconds: 200), () {
            if(_spinWheelResult != null) {
              showPopupSuccessGame();
            }
          });
        }
      });
  }

  // void _spinWheel() {
  //   final angleSelected = rateItem * _targetIndex;
  //   final randomAngle = 13 * 2 * pi + (_targetIndex * 2 * pi);
  //   final targetAngle = randomAngle - angleSelected;
  //
  //   _animation = Tween<double>(begin: 0, end: targetAngle)
  //       .animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
  //
  //   _controller.reset();
  //   _controller.forward();
  // }

  @override
  void dispose() {
    _spinningTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _startSpinningAndCallApi() {
    log("------_startSpinningAndCallApi: ${_animation.isAnimating} | ${_spinningTimer?.isActive}");
    if (_animation.isAnimating || _spinningTimer?.isActive == true) return;

    _spinningTimer = Timer.periodic(Duration(milliseconds: 16), (_) {
      if (_targetIndex >= 0) {
        return;
      }
      _angle.value += speedDefault;
    });
    widget.onStartSpinWheel();
  }

  void _stopSpinningAndSlowDown() {
    log("------_stopSpinningAndSlowDown:");
    _spinningTimer?.cancel();
    _angle.value = 0;
    final double angleNow = _angle.value;
    final double rateItem = 2 * pi / widget.rewards.length;
    final double targetAngle = 10 * 2 * pi - (_targetIndex * rateItem);

    _animation = Tween<double>(
      begin: angleNow,
      end: angleNow + targetAngle,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    _controller.reset();
    _controller.forward();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    return BlocListener<HomeBloc, HomeState>(
      listenWhen: (previous, current) =>
          previous.spinWheelResult != current.spinWheelResult ||
          previous.isStopSpinWheel != current.isStopSpinWheel,
      listener: (BuildContext context, state) {
        log("------selectedIndexBlocListener: ${state.isStopSpinWheel} | ${state.spinWheelResult} | $_isResultReceived");
        if (state.isStopSpinWheel == true) {
          _targetIndex = 0;
          _spinWheelResult = null;
          return _stopSpinningAndSlowDown();
        }
        SpinWheelResult? spinWheelResult = state.spinWheelResult;
        if (spinWheelResult == null) {
          return;
        }

        final indexBonus = widget.rewards.indexWhere((element) =>
            element.name.trim().toLowerCase() ==
            spinWheelResult.name?.trim().toLowerCase());
        if (indexBonus >= 0 && !_isResultReceived) {
          _isResultReceived = true;
          _targetIndex = indexBonus;
          _spinWheelResult = spinWheelResult;
          _stopSpinningAndSlowDown();
        } else {
          _targetIndex = 0;
          _stopSpinningAndSlowDown();
        }
      },
      child: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          final sizeBody = constraints.maxHeight;
          final paddingSize = constraints.maxHeight * 0.045;
          final paddingSize2 = paddingSize * 0.4;
          final sizeWheel = sizeBody - paddingSize * 2 - paddingSize2 * 4;
          return Container(
            padding: EdgeInsets.all(paddingSize),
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
            child: Container(
              width: double.infinity,
              height: double.infinity,
              decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                      color: AppColor.luckyWheelBottom, width: paddingSize2)),
              child: Container(
                width: double.infinity,
                height: double.infinity,
                decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.red, width: paddingSize2)),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    ValueListenableBuilder(
                        valueListenable: _angle,
                        builder: (_, angle, __) {
                          return Transform.rotate(
                            angle: angle - (fistRotate + errorRate),
                            child: CustomPaint(
                              size: Size(sizeWheel, sizeWheel),
                              painter: WheelPainter(
                                  images: _prizeImages,
                                  selectedIndex: _targetIndex,
                                  rewards: widget.rewards),
                            ),
                          );
                        }),
                    InkWell(
                      onTap: () {
                        if (!_animation.isAnimating) {
                          int remainTimes = context.read<HomeBloc>().state.miniGame?.remainTimes ?? 0;
                          if (remainTimes <= 0) {
                            PopupController.showPopupSuccessGame(type: EnumPopupSuccessGame.turnEnds);
                            return;
                          }
                          _startSpinningAndCallApi();
                        }
                      },
                      child: Image.asset(
                        AppAssets.icButtonWheel,
                        width: sizeWheel * 0.35,
                        height: sizeWheel * 0.35,
                      ),
                    )
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  @override
  bool get wantKeepAlive => true;
}
