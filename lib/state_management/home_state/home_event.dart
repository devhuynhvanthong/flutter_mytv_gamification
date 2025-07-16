import 'package:b2c_mytv_gamification_flutter/base/state/base_event.dart';

abstract class HomeEvent extends BaseEvent {}

class InitDataHomeEvent extends HomeEvent {}
class UseTurnSpinWheel extends HomeEvent {}
class SpinWheel extends HomeEvent {
  final String transactionId;

  SpinWheel(this.transactionId);
}
class ResetSpinWheel extends HomeEvent {}
class UpdateCountTurn extends HomeEvent {
  final int? countTurn;
  UpdateCountTurn(this.countTurn);
}