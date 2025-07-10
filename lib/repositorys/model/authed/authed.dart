import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../helper/convert_model_helper.dart';

part 'authed.freezed.dart';
part 'authed.g.dart';

@freezed
abstract class Authed with _$Authed {
  const factory Authed({
    @JsonKey(name: "session", fromJson: stringConverter) String? session,
    @JsonKey(name: "profile_id", fromJson: stringConverter) final String? profileId,
    @JsonKey(name: "username", fromJson: stringConverter) final String? username,
    @JsonKey(name: "member_id", fromJson: stringConverter) final String? memberId,
    @JsonKey(name: "device_id", fromJson: stringConverter) final String? deviceId,
    @JsonKey(name: "mobile", fromJson: stringConverter) final String? mobile,
  }) = _Authed;

  factory Authed.fromJson(Map<String, dynamic> json) =>
      _$AuthedFromJson(json);
}