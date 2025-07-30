import 'package:b2c_mytv_gamification_flutter/repositorys/enum/enum_type_reward.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../helper/convert_model_helper.dart';

part 'ctkm_present_map.freezed.dart';
part 'ctkm_present_map.g.dart';

@freezed
abstract class CtkmPresentMap with _$CtkmPresentMap {
  const factory CtkmPresentMap({
    @JsonKey(name: "id", fromJson: stringConverter) required String id,
    @JsonKey(name: "campaignCode", fromJson: stringConverter) required String campaignCode,
    @JsonKey(name: "campaignDetailCode", fromJson: stringConverter) String? campaignDetailCode,
    @JsonKey(name: "presentCode", fromJson: stringConverter) String? presentCode,
    @JsonKey(name: "presentType") required int type,
    @JsonKey(name: "presentName", fromJson: stringConverter) String? name,
    @JsonKey(name: "presentIcon", fromJson: stringConverter) String? icon,
    @JsonKey(name: "amount") int? tokenGame,
    @JsonKey(name: "numAllowTotal") int? numAllowTotal,
    @JsonKey(name: "numAllowDay") int? numAllowDay,
    @JsonKey(name: "issuedNumTotal") int? issuedNumTotal,
    @JsonKey(name: "numAllowRemain") int? numAllowRemain,
    @JsonKey(name: "isSpecialItem", fromJson: stringConverter) String? isSpecialItem,
  }) = _CtkmPresentMap;

  factory CtkmPresentMap.fromJson(Map<String, dynamic> json) =>
      _$CtkmPresentMapFromJson(json);
}

extension CtkmPresentMapExtension on CtkmPresentMap {

  bool isSpecial() {
    return isSpecialItem == "1";
  }

  EnumTypeReward getRewardType() {
    if (presentCode == EnumTypeReward.artifact.value) {
      return EnumTypeReward.artifact;
    } else if (presentCode == EnumTypeReward.eVoucher.value) {
      return EnumTypeReward.eVoucher;
    } else if (presentCode == EnumTypeReward.turn.value) {
      return EnumTypeReward.turn;
    } else if (presentCode == EnumTypeReward.topUp.value) {
      return EnumTypeReward.topUp;
    } else {
      return EnumTypeReward.wish;
    }
  }
}