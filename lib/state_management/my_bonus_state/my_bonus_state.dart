import 'package:b2c_mytv_gamification_flutter/repositorys/model/history_item/history_item.dart';

import '../../base/state/base_state.dart';

class MyBonusState extends BaseState {
  final List<HistoryItem>? history;
  final List<HistoryItem>? myBonus;

  MyBonusState({this.history, this.myBonus});

  MyBonusState copyWith(
      {List<HistoryItem>? history, List<HistoryItem>? myBonus}) {
    return MyBonusState(
      history: history ?? this.history,
      myBonus: myBonus ?? this.myBonus,
    );
  }

  @override
  List<Object?> get props => [history, myBonus];
}
