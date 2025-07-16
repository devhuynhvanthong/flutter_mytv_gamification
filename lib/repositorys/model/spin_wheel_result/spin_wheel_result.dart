import 'package:b2c_mytv_gamification_flutter/helper/convert_model_helper.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/enum/enum_type_reward.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'spin_wheel_result.freezed.dart';
part 'spin_wheel_result.g.dart';

@freezed
abstract class SpinWheelResult with _$SpinWheelResult {
  const factory SpinWheelResult({
    @JsonKey(name: "giftName", fromJson: stringConverter) String? name,
    @JsonKey(name: "giftCode", fromJson: stringConverter) String? code,
    @JsonKey(name: "giftImage", fromJson: stringConverter) String? image,
    @JsonKey(name: "partnerGiftId", fromJson: stringConverter) String? giftId,
    @JsonKey(name: "partnerTransactionId", fromJson: stringConverter) String? transactionId,
    @JsonKey(name: "remainTimes", fromJson: stringConverter) String? remainTimes
  }) = _SpinWheelResult;

  factory SpinWheelResult.fromJson(Map<String, dynamic> json) =>
      _$SpinWheelResultFromJson(json);
}

extension SpinWheelResultExtension on SpinWheelResult {
  bool isShowDetail() {
    return code != EnumTypeReward.wish.value;
  }
}