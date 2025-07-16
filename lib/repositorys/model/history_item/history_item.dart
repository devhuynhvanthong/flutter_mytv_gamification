import 'dart:developer';

import 'package:b2c_mytv_gamification_flutter/helper/convert_model_helper.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/enum/enum_mission_code.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/enum/enum_type_history_item.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'history_item.freezed.dart';
part 'history_item.g.dart';

@freezed
abstract class HistoryItem with _$HistoryItem {
  const factory HistoryItem({
    @JsonKey(name: "typeGroup", fromJson: stringConverter) String? typeGroup,
    @JsonKey(name: "giftImage", fromJson: stringConverter) String? giftImage,
    @JsonKey(name: "giftName", fromJson: stringConverter) String? name,
    @JsonKey(name: "historyIconUrl", fromJson: stringConverter) String? historyIconUrl,
    @JsonKey(name: "quantity", fromJson: stringConverter) String? quantity,
    @JsonKey(name: "createDate", fromJson: stringConverter) String? createDate,
    @JsonKey(name: "expireDate", fromJson: stringConverter) String? expireDate,
    @JsonKey(name: "transactionId", fromJson: stringConverter) String? transactionId,
    @JsonKey(name: "partnerGiftId", fromJson: stringConverter) String? partnerGiftId,
    @JsonKey(name: "partnerTransactionId", fromJson: stringConverter) String? partnerTransactionId,
    @JsonKey(name: "desciption", fromJson: stringConverter) String? desciption,
  }) = _HistoryItem;

  factory HistoryItem.fromJson(Map<String, dynamic> json) =>
      _$HistoryItemFromJson(json);
}

extension HistoryItemExtension on HistoryItem {

  EnumTypeHistoryItem getType() {
    EnumTypeHistoryItem result = EnumTypeHistoryItem.reduceTurn;
    if (typeGroup == EnumTypeHistoryItem.increaseTurn.value) {
      result = EnumTypeHistoryItem.increaseTurn;
    } else if (typeGroup == EnumTypeHistoryItem.artifact.value) {
      result = EnumTypeHistoryItem.artifact;
    }
    return result;
  }

  String getName() {
    String? result;
    if(getType() == EnumTypeHistoryItem.artifact) {
      result = name;
    } else {
      result = desciption;
    }
    return result ?? "";
  }

  String getImage() {
    String? result;
    if(getType() == EnumTypeHistoryItem.artifact) {
      result = giftImage;
    } else {
      result = historyIconUrl;
    }

    return result ?? "";
  }
}