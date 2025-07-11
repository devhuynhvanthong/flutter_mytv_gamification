enum QueryNativeAction {
  appChannel("gamification_channel");

  final String value;
  const QueryNativeAction(this.value);
}

class QueryNativeEventType {

  QueryNativeEventType._privateConstructor();

  static const String initData = "initData";
  static const String updateAppAuthed = "authed_app";
  static const String updateGameAuthed = "authed_game";
  static const String missionTelevision = "mission_television";
  static const String missionMovie = "mission_movie";
  static const String missionPackage = "mission_buy_package";
  static const String missionEvaluate = "mission_evaluate";
  static const String missionEvaluateSuccess = "mission_evaluate_success";
  static const String closeGame = "close_game";

  static const String userHashCode = "user_hash_code";
  static const String tokenGame = "token_game";
}