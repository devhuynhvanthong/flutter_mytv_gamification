import 'package:b2c_mytv_gamification_flutter/helper/convert_model_helper.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/model/mini_game/mission_item/mission_item.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'mission.freezed.dart';
part 'mission.g.dart';

@freezed
abstract class Mission with _$Mission {
  const factory Mission({
    @JsonKey(name: "remainTimes") int? remainTimes,
    @JsonKey(name: "minWatchTime", fromJson: stringConverter) String? minWatchTime,
    @JsonKey(name: "listMission") List<MissionItem>? listMission,
  }) = _Mission;

  factory Mission.fromJson(Map<String, dynamic> json) =>
      _$MissionFromJson(json);
}