import 'package:b2c_mytv_gamification_flutter/repositorys/model/mini_game/mission/mission.dart';

import '../../base/state/base_state.dart';

class MissionState extends BaseState {
  final Mission? mission;
  final bool? isErrorApi;

  MissionState({this.mission, this.isErrorApi});

  MissionState copyWith({Mission? mission, bool? isErrorApi}) {
    return MissionState(
        mission: mission ?? this.mission,
        isErrorApi: isErrorApi ?? this.isErrorApi);
  }

  @override
  List<Object?> get props => [mission, isErrorApi];
}
