class Routes {
  Routes._privateConstructor();

  /// path của Route bắt buộc / ở trước.
  static const String splashScreen = '/';
  static const String homeScreen = '/home_screen';
  static const String addPlayTurnScreen = '/add_play_turn_screen';
  static const String myBonusScreen = '/my_bonus_screen';
  static const String rulesScreen = '/rules_screen';
  static const String webViewScreen = '/webview_screen';
}

class QueryRouterParams {
  QueryRouterParams._privateConstructor();

  static const String urlLoad = 'urlLoad';
  static const String title = 'title';
  static const String remainTimes = 'remainTimes';
}
