import 'dart:developer';
import 'dart:ui' as ui;

import 'package:b2c_mytv_gamification_flutter/main.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/model/ctkm_present_map/ctkm_present_map.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/model/device_info/device_info.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/model/mini_game/mini_game.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/model/profile/profile.dart';
import 'package:injectable/injectable.dart';

@LazySingleton()
class DataStorage {
  late DeviceInfo deviceInfo;
  Profile? profile;
  late MiniGame miniGame;
  List<ui.Image>? prizeImages;
  late String serverTime;
  int wishIndex = -1;

  String getRequestId() {
    DateTime time = getServerTime();
    try {
      return "${deviceInfo.deviceId}${time.millisecondsSinceEpoch}";
    } catch (e) {
      return time.millisecondsSinceEpoch.toString();
    }
  }

  DateTime getServerTime() {
    DateTime? dateTime = DateTime.tryParse(serverTime);
    if (dateTime == null) {
      return DateTime.now();
    }
    return dateTime.add(appStopwatch.elapsed);
  }

  bool isLoadedMiniGame() {
    try {
      return miniGame.ctkmPresentMap != null;
    } catch (e) {
      return false;
    }
  }

  bool isLoadedImages() {
    List<ui.Image>? images = prizeImages;
    List<CtkmPresentMap>? listRewards;
    try {
      listRewards = miniGame.ctkmPresentMap;
    } catch (e) {
      return false;
    }
    if (images == null || listRewards == null) {
      return false;
    }
    return images.length >= listRewards.length;
  }

  bool isActive() {
    return profile != null;
  }
}
