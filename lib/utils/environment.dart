
import 'package:b2c_app_htv_phone_flutter/ext/app_ext.dart';
import 'package:b2c_app_htv_phone_flutter/repositorys/enum/enum_env.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';

import '../services/app_store.dart';

@LazySingleton()
class EnvironmentApp {

  String getBaseUrl() {
    final baseUrl = dotenv.env["BASE_URL"];
    if (baseUrl == null || baseUrl.isEmpty) {
      throw Exception("BASE_URL is not set in .env");
    }
    return baseUrl;
  }

  String getDeviceType() {
    final deviceType = dotenv.env["DEVICE_TYPE"];
    if (deviceType == null || deviceType.isEmpty) {
      throw Exception("DEVICE_TYPE is not set in .env");
    }
    return deviceType;
  }

  String getPlatForm() {
    final deviceType = dotenv.env["PLATFORM"];
    if (deviceType == null || deviceType.isEmpty) {
      throw Exception("PLATFORM is not set in .env");
    }
    return deviceType;
  }

  String getOnlineEnv() {
    final environment = dotenv.env["HASH_ONLINE_VALUE_ENV"];
    if (environment == null || environment.isEmpty) {
      throw Exception("HASH_ONLINE_VALUE_ENV is not set in .env");
    }
    return environment;
  }

  String getStagingEnv() {
    final environment = dotenv.env["HASH_STAGING_VALUE_ENV"];
    if (environment == null || environment.isEmpty) {
      throw Exception("HASH_STAGING_VALUE_ENV is not set in .env");
    }
    return environment;
  }
}