import 'package:b2c_mytv_gamification_flutter/helper/convert_model_helper.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'voucher.freezed.dart';
part 'voucher.g.dart';

@freezed
abstract class Voucher with _$Voucher {
  const factory Voucher({
    @JsonKey(name: "voucherCode", fromJson: stringConverter)
    String? voucherCode,
    @JsonKey(name: "pinCode", fromJson: stringConverter)
    String? pinCode,
  }) = _Voucher;

  factory Voucher.fromJson(Map<String, dynamic> json) =>
      _$VoucherFromJson(json);
}