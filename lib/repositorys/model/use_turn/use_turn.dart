import 'package:b2c_mytv_gamification_flutter/helper/convert_model_helper.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'use_turn.freezed.dart';
part 'use_turn.g.dart';

@freezed
abstract class UseTurn with _$UseTurn {
  const factory UseTurn({
    @JsonKey(name: "remainTimes", fromJson: stringConverter) final String? remainTimes,
    @JsonKey(name: "transactionId", fromJson: stringConverter) final String? transactionId,
  }) = _UseTurn;

  factory UseTurn.fromJson(Map<String, dynamic> json) =>
      _$UseTurnFromJson(json);
}