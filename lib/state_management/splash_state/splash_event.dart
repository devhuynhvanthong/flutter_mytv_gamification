import 'package:b2c_mytv_gamification_flutter/base/state/base_event.dart';

abstract class SplashEvent extends BaseEvent {}
class FetchInitData extends SplashEvent {}
class FetchGeneralToken extends SplashEvent {
  final bool? isReAuthed;
  FetchGeneralToken([this.isReAuthed]);
}
class IncreaseCurrentPosition extends SplashEvent {
  final Duration duration;
  IncreaseCurrentPosition(this.duration);
}
class FetchMiniListGame extends SplashEvent {}