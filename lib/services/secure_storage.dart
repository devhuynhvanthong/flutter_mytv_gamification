import 'package:b2c_mytv_gamification_flutter/base/base_secure_store.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/model/authed/authed.dart';
import 'package:injectable/injectable.dart';

@Singleton()
class SessionManager {
  late String _accessToken;
  Authed? authed;

  String getAccessToken([bool isBearer = false]) {
    String assessToken = _accessToken;

    if (isBearer) {
      return "Bearer $assessToken";
    }
    return assessToken;
  }

  void setAccessToken(String value) {
    _accessToken = value;
  }

  bool isActive() {
    try {
      return authed != null && _accessToken.isNotEmpty;
    } catch (e) {
      return false;
    }
  }
}
