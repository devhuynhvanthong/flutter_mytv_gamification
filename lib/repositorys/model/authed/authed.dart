import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../helper/convert_model_helper.dart';

part 'authed.freezed.dart';
part 'authed.g.dart';

@freezed
abstract class Authed with _$Authed {
  const factory Authed({
    @JsonKey(name: "userHashCode", fromJson: stringConverter) required String userHashCode,
    @JsonKey(name: "tokenGame", fromJson: stringConverter) required String tokenGame,
  }) = _Authed;

  factory Authed.fromJson(Map<String, dynamic> json) =>
      _$AuthedFromJson(json);
}