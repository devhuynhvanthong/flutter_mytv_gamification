import 'package:b2c_mytv_gamification_flutter/base/state/base_event.dart';

abstract class DetailArtifactEvent extends BaseEvent {}
class FetchArtifactDetail extends DetailArtifactEvent {
  final String giftId;
  final String transactionId;

  FetchArtifactDetail({required this.giftId, required this.transactionId});
}