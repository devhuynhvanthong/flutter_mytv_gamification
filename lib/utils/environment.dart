import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:injectable/injectable.dart';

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
}
