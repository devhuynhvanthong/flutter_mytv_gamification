import 'package:b2c_mytv_gamification_flutter/helper/convert_model_helper.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/enum/enum_mission_code.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'mission_item.freezed.dart';

part 'mission_item.g.dart';

@freezed
abstract class MissionItem with _$MissionItem {
  const factory MissionItem({
    @JsonKey(name: "missionCode", fromJson: stringConverter) String? code,
    @JsonKey(name: "title", fromJson: stringConverter) String? title,
    @JsonKey(name: "description", fromJson: stringConverter) String? description,
    @JsonKey(name: "limitDay") int? limitDay,
    @JsonKey(name: "turnCompleted") int? turnCompleted,
    @JsonKey(name: "numTurnReceive", fromJson: stringConverter) String? numTurnReceive,
    @JsonKey(name: "progessCompleted") int? progessCompleted,
    @JsonKey(name: "progressTotal") int? progressTotal,
  }) = _MissionItem;

  factory MissionItem.fromJson(Map<String, dynamic> json) =>
      _$MissionItemFromJson(json);
}

extension MissionItemExtension on MissionItem {
  EnumMissionCode getCode() {
    EnumMissionCode codeResult = EnumMissionCode.package;
    switch (code) {
      case "VIDEO":
        codeResult = EnumMissionCode.video;
        break;
      case "TELEVISION":
        codeResult = EnumMissionCode.television;
        break;
      case "EVALUATE":
        codeResult = EnumMissionCode.evaluate;
        break;
    }
    return codeResult;
  }
}
