import 'package:b2c_mytv_gamification_flutter/repositorys/model/mini_game/mini_game.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/model/spin_wheel_result/spin_wheel_result.dart';

import '../../base/state/base_state.dart';

class HomeState extends BaseState {
  final MiniGame? miniGame;
  final SpinWheelResult? spinWheelResult;
  final bool? isStopSpinWheel;

  HomeState({this.miniGame, this.spinWheelResult, this.isStopSpinWheel});

  HomeState restartSpinWheel(
      {required SpinWheelResult? spinWheelResult,
      required bool isStopSpinWheel,
      int? remainTimes}) {
    MiniGame? mini = miniGame?.copyWith(remainTimes: remainTimes ?? miniGame?.remainTimes);
    return HomeState(
        isStopSpinWheel: isStopSpinWheel,
        spinWheelResult: spinWheelResult,
        miniGame: mini);
  }

  HomeState copyWith(
      {MiniGame? miniGame,
      SpinWheelResult? spinWheelResult,
      bool? isStopSpinWheel}) {
    return HomeState(
        isStopSpinWheel: isStopSpinWheel ?? this.isStopSpinWheel,
        spinWheelResult: spinWheelResult ?? this.spinWheelResult,
        miniGame: miniGame ?? this.miniGame);
  }

  @override
  List<Object?> get props => [miniGame, spinWheelResult, isStopSpinWheel];
}
