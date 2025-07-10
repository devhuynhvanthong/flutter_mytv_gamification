import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../helper/convert_model_helper.dart';

part 'ctkm_present_map.freezed.dart';
part 'ctkm_present_map.g.dart';

@freezed
abstract class CtkmPresentMap with _$CtkmPresentMap {
  const factory CtkmPresentMap({
    @JsonKey(name: "id", fromJson: stringConverter) required String id,
    @JsonKey(name: "campaignCode", fromJson: stringConverter) required String campaignCode,
    @JsonKey(name: "campaignDetailCode", fromJson: stringConverter) required String campaignDetailCode,
    @JsonKey(name: "presentCode", fromJson: stringConverter) required String presentCode,
    @JsonKey(name: "presentType") required int type,
    @JsonKey(name: "presentName", fromJson: stringConverter) required String name,
    @JsonKey(name: "presentIcon", fromJson: stringConverter) required String icon,
    @JsonKey(name: "amount") required int? tokenGame,
    @JsonKey(name: "numAllowTotal") required int? numAllowTotal,
    @JsonKey(name: "numAllowDay") required int? numAllowDay,
    @JsonKey(name: "issuedNumTotal") required int? issuedNumTotal,
    @JsonKey(name: "numAllowRemain") required int? numAllowRemain,
  }) = _CtkmPresentMap;

  factory CtkmPresentMap.fromJson(Map<String, dynamic> json) =>
      _$CtkmPresentMapFromJson(json);
}