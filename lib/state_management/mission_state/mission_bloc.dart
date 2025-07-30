import 'dart:convert';

import 'package:b2c_mytv_gamification_flutter/base/state/base_bloc.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/controller/app_controller.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/controller/game_controller.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/data/app_assets.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/data/urls.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/model/mini_game/mission/mission.dart';
import 'package:b2c_mytv_gamification_flutter/router/router_config.dart';
import 'package:b2c_mytv_gamification_flutter/state_management/home_state/home_bloc.dart';
import 'package:b2c_mytv_gamification_flutter/state_management/home_state/home_event.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';

import 'mission_event.dart';
import 'mission_state.dart';

class MissionBloc extends BaseBloc<MissionEvent, MissionState> {
  MissionBloc() : super(MissionState()) {
    on<FetchMissionList>(_fetchMissionList);
  }
  final GameController _gameController = GetIt.instance.get<GameController>();

  Future<void> _fetchMissionList(
      FetchMissionList event, Emitter<MissionState> emit) {
    // return _loadDataSample(emit);

    return postRequester(Urls.getListMission,
        fromJsonT: (obj) => Mission.fromJson(obj as Map<String, dynamic>),
        onError: (_) {
          emit(state.copyWith(mission: Mission(listMission: [])));
        },
        onFailed: (_) {
          emit(state.copyWith(mission: Mission(listMission: [])));
        },
        isShowError: false,
        isShowLoading: false,
        onSuccess: (response) {
          if (response != null) {
            AppController.updateCountTurn(response.remainTimes);
            _gameController.pushUpdateMinWatchTime(response.minWatchTime);
            emit(state.copyWith(mission: response));
          } else {
            emit(state.copyWith(mission: Mission(listMission: [])));
          }
        });
  }

  Future<void> _loadDataSample(Emitter<MissionState> emit) async {
    final String response =
    await rootBundle.loadString(AppAssets.sampleMission);
    final Mission data = Mission.fromJson(json.decode(response));
    return emit(state.copyWith(mission: data));
  }
}
