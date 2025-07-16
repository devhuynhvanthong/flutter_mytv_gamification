import 'dart:developer';

import 'package:b2c_mytv_gamification_flutter/base/state/base_bloc.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/data/data_store.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/data/urls.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/enum/enum_format.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/enum/enum_type_content.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/enum/enum_type_reward.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/model/mini_game/mini_game.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/model/spin_wheel_result/spin_wheel_result.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:intl/intl.dart';

import 'home_event.dart';
import 'home_state.dart';

class HomeBloc extends BaseBloc<HomeEvent, HomeState> {
  HomeBloc() : super(HomeState()) {
    on<InitDataHomeEvent>(_initDataHomeEvent);
    on<SpinWheel>(_spinWheel);
    on<ResetSpinWheel>(_resetSpinWheel);
    on<UpdateCountTurn>(_updateCountTurn);
  }

  final DataStorage _dataStorage = GetIt.instance.get<DataStorage>();

  void _initDataHomeEvent(InitDataHomeEvent event, Emitter<HomeState> emit) {
    emit(state.copyWith(miniGame: _dataStorage.miniGame));
  }

  void _resetSpinWheel(ResetSpinWheel event, Emitter<HomeState> emit) {
    emit(state.copyWith(isStopSpinWheel: false, spinWheelResult: null));
  }

  void _updateCountTurn(UpdateCountTurn event, Emitter<HomeState> emit) {
    emit(state.copyWith(
        miniGame: state.miniGame?.copyWith(remainTimes: event.countTurn)));
  }

  Future<void> _spinWheel(SpinWheel event, Emitter<HomeState> emit) {
    emit(state.restartSpinWheel(isStopSpinWheel: false, spinWheelResult: null));
    return postRequester(Urls.spinWheel,
        fromJsonT: (obj) =>
            SpinWheelResult.fromJson(obj as Map<String, dynamic>),
        data: {
          "remainTimes": (state.miniGame?.remainTimes ?? 0).toString(),
          "currentDate": DateFormat(EnumDateFormat.spinWheel.value)
              .format(_dataStorage.getServerTime())
        },
        onFailed: () {
          log("------------- onFailed");
          emit(state.restartSpinWheel(isStopSpinWheel: true, spinWheelResult: null));
        },
        onError: (error) {
          log("------------- error: $error");
          emit(state.restartSpinWheel(isStopSpinWheel: true, spinWheelResult: null));
        },
        onSuccess: (response) {
          MiniGame? miniGame = state.miniGame;
          if (miniGame == null) {
            log("------------- miniGame == null");
            return emit(
                state.restartSpinWheel(isStopSpinWheel: true, spinWheelResult: null));
          }

          int remainTimes = (miniGame.remainTimes ?? 1) - 1;

          if (response == null) {
            log("------------- response == null");
            return emit(state.copyWith(
                isStopSpinWheel: false,
                spinWheelResult: SpinWheelResult().copyWith(code: EnumTypeReward.wish.value),
                miniGame: miniGame.copyWith(remainTimes: remainTimes)));
          }

          log("------------- previousSpinWheelResult: ${state.spinWheelResult}");
          emit(state.copyWith(
              isStopSpinWheel: false,
              spinWheelResult: response,
              miniGame: miniGame.copyWith(remainTimes: remainTimes)));
        });
  }
}
