import 'package:b2c_mytv_gamification_flutter/repositorys/model/ctkm_present_map/ctkm_present_map.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'mini_game.freezed.dart';

part 'mini_game.g.dart';

@freezed
abstract class MiniGame with _$MiniGame {
  const factory MiniGame({
    @JsonKey(name: "remainTimes") int? remainTimes,
    @JsonKey(name: "ctkmPresentMap") List<CtkmPresentMap>? ctkmPresentMap,
    @JsonKey(name: "popupTimes") int? popupTimes,
  }) = _MiniGame;

  factory MiniGame.fromJson(Map<String, dynamic> json) =>
      _$MiniGameFromJson(json);
}
