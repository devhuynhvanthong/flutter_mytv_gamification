import 'package:b2c_mytv_gamification_flutter/base/state/base_event.dart';

abstract class AppEvent extends BaseEvent {}

class SetIsShowNavBar extends AppEvent {
  final bool? isShowNavBar;
  SetIsShowNavBar(this.isShowNavBar);
}
class SetIsHeaderTopBar extends AppEvent {
  final bool? isHeaderTopBar;
  SetIsHeaderTopBar(this.isHeaderTopBar);
}
class SetActionBar extends AppEvent {
  final bool? isHeaderTopBar;
  SetActionBar(this.isHeaderTopBar);
}
class ShowLoading extends AppEvent {
  final bool? isShowLoading;
  ShowLoading(this.isShowLoading);
}