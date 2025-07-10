import 'package:b2c_app_htv_phone_flutter/base/base_secure_store.dart';
import 'package:injectable/injectable.dart';

@Singleton()
class SessionManager extends BaseSecureStorage {
  static const String _accessTokenKey = "ACCESS_TOKEN";

  Future<String?> getAccessToken([bool isBearer = false]) async {
    String? assessToken = await readValue(_accessTokenKey);

    if (isBearer && assessToken != null) {
      return "Bearer $assessToken";
    }
    return assessToken;
  }

  void setAccessToken(String value) {
    write(_accessTokenKey, value);
  }

  Future<bool> isLoginSuccess() async {
    return await getAccessToken() != null;
  }
}
