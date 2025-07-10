import 'package:b2c_app_htv_phone_flutter/repositorys/model/authed/authed.dart';
import 'package:b2c_app_htv_phone_flutter/repositorys/model/device_info/device_info.dart';
import 'package:b2c_app_htv_phone_flutter/repositorys/model/mini_game/mini_game.dart';
import 'package:b2c_app_htv_phone_flutter/repositorys/model/profile/profile.dart';
import 'package:injectable/injectable.dart';

@LazySingleton()
class DataStorage {
  late DeviceInfo deviceInfo;
  Profile? profile;
  late MiniGame miniGame;

  String getRequestId() {
    DateTime time = DateTime.now();
    try {
      return "${deviceInfo.deviceId}${time.millisecondsSinceEpoch}";
    } catch (e) {
      return time.millisecondsSinceEpoch.toString();
    }
  }
}
