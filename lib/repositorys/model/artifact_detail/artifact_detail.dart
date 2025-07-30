import 'package:b2c_mytv_gamification_flutter/repositorys/enum/enum_code_reward_evoucher.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/enum/enum_type_reward.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../helper/convert_model_helper.dart';
import 'voucher/voucher.dart';

part 'artifact_detail.freezed.dart';

part 'artifact_detail.g.dart';

@freezed
abstract class ArtifactDetail with _$ArtifactDetail {
  const factory ArtifactDetail({
    @JsonKey(name: "presentIconSmall", fromJson: stringConverter)
    String? presentIconSmall,
    @JsonKey(name: "presentName", fromJson: stringConverter)
    String? presentName,
    @JsonKey(name: "description", fromJson: stringConverter)
    String? description,
    @JsonKey(name: "presentCode", fromJson: stringConverter)
    String? presentCode,
    @JsonKey(name: "presentType", fromJson: stringConverter)
    String? presentType,
    @JsonKey(name: "voucher")
    Voucher? voucher,
    @JsonKey(name: "expireDate")
    String? expireDate,
  }) = _ArtifactDetail;

  factory ArtifactDetail.fromJson(Map<String, dynamic> json) =>
      _$ArtifactDetailFromJson(json);
}

extension ArtifactDetailExtension on ArtifactDetail {
  bool isArtifact() {
    return presentCode == EnumTypeReward.artifact.value;
  }

  bool isGrab() {
    return presentCode == EnumTypeReward.eVoucher.value &&
        presentType?.contains(EnumCodeRewardEVoucher.grap.value) == true && voucher?.voucherCode != null;
  }

  bool isCGV() {
    return presentCode == EnumTypeReward.eVoucher.value &&
        presentType?.contains(EnumCodeRewardEVoucher.cgv.value) == true;
  }

  bool isMyTV() {
    return presentCode == EnumTypeReward.eVoucher.value &&
        presentType?.contains(EnumCodeRewardEVoucher.mytv.value) == true;
  }

}
