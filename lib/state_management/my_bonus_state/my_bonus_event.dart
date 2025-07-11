import 'package:b2c_mytv_gamification_flutter/base/state/base_event.dart';

abstract class MyBonusEvent extends BaseEvent {}
class FetchMyBonusInitData extends MyBonusEvent {}
class FetchMyBonus extends MyBonusEvent {}
class FetchHistory extends MyBonusEvent {}
class LoadMoreHistory extends MyBonusEvent {}