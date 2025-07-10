import 'package:b2c_app_htv_phone_flutter/repositorys/model/authed/authed.dart';
import 'package:b2c_app_htv_phone_flutter/repositorys/model/device_info/device_info.dart';
import 'package:injectable/injectable.dart';

@LazySingleton()
class DataStorage {
  late DeviceInfo deviceInfo;
  Authed? authed;

  String getRequestId() {
    DateTime time = DateTime.now();
    try {
      return "${deviceInfo.deviceId}${time.millisecondsSinceEpoch}";
    } catch (e) {
      return time.millisecondsSinceEpoch.toString();
    }
  }

  void reset() {
    authed = null;
  }
}
