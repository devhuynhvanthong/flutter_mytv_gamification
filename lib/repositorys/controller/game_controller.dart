import 'dart:developer';
import 'dart:io';

import 'package:b2c_mytv_gamification_flutter/repositorys/controller/app_controller.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/data/data_store.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/enum/plugin_native/enum_query_view.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/model/authed/authed.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/model/device_info/device_info.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/model/profile/profile.dart';
import 'package:b2c_mytv_gamification_flutter/services/secure_storage.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:package_info_plus/package_info_plus.dart';


final Stopwatch appStopwatch = Stopwatch();

@Singleton()
class GameController {
  static const String _keyMethodChannel = "gamification_channel";
  MethodChannel methodChannel = const MethodChannel(_keyMethodChannel);
  SessionManager get sessionManager => GetIt.instance<SessionManager>();
  DataStorage get _dataStorage => GetIt.instance.get<DataStorage>();

  GameController() {
    methodChannel.setMethodCallHandler((call) async {
      log('----------- call.method: ${call.method} | call.arguments: ${call.arguments}');
      switch (call.method) {
        case QueryNativeEventType.updateAppAuthed:
          if(sessionManager.isActive()) {
            String? accessToken = call.arguments;
            if(accessToken != null) {
              sessionManager.setAccessToken(accessToken);
            } else {
              throw Exception("accessToken is null");
            }
          }
          break;
        case QueryNativeEventType.initData:
          log("--------------initData func");
          _initData(call.arguments);
          break;
        default:
          break;
      }
    });
  }

  void pushGameAuthed() {
    Authed? authed = sessionManager.authed;
    if(authed == null) {
      throw Exception("Authed is null");
    }
    methodChannel.invokeMethod(QueryNativeEventType.updateGameAuthed, {
      QueryNativeEventType.userHashCode: authed.userHashCode,
      QueryNativeEventType.tokenGame: authed.tokenGame,
    });
  }

  void pushMissionTelevision() {
    methodChannel.invokeMethod(QueryNativeEventType.missionTelevision);
  }

  void pushMissionMovie() {
    methodChannel.invokeMethod(QueryNativeEventType.missionMovie);
  }

  void pushMissionPackage() {
    methodChannel.invokeMethod(QueryNativeEventType.missionPackage);
  }

  void pushMissionEvaluate() {
    methodChannel.invokeMethod(QueryNativeEventType.missionEvaluate);
  }

  void pushCloseGame() {
    methodChannel.invokeMethod(QueryNativeEventType.closeGame);
  }

  void _initData(arguments) async {
    final deviceId = arguments['deviceId'];
    final memberId = arguments['memberId'];
    final profileId = arguments['profileId'];
    final manufacturerId = arguments['manufacturerId'];
    final accessToken = arguments['accessToken'];
    final env = arguments['env'];
    final serverTime = arguments['serverTime'];

    if (accessToken == null ||
        deviceId == null ||
        manufacturerId == null ||
        serverTime == null ||
        memberId == null ||
        profileId == null) {
      return;
    }

    await AppController.setupEnv(env);

    _dataStorage.serverTime = serverTime;
    appStopwatch.start();

    sessionManager.setAccessToken(accessToken);

    await _setupDeviceInfo(manufacturerId);
    _dataStorage.profile = Profile(
      deviceId: deviceId,
      memberId: memberId,
      profileId: profileId,
    );

  }

  Future<void> _setupDeviceInfo(String manufacturerId) async {
    DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
    PackageInfo packageInfo = await PackageInfo.fromPlatform();

    String deviceName;
    String deviceModel;
    String deviceVersion;
    String osVersion;
    String versionName;
    String versionNumber;
    String osSDKVersion;

    if (Platform.isAndroid) {
      AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
      deviceName = "${androidInfo.manufacturer} ${androidInfo.model}";
      deviceModel = androidInfo.model;
      deviceVersion = androidInfo.version.release;
      osSDKVersion = androidInfo.version.sdkInt.toString();
      osVersion = androidInfo.version.release;
    } else {
      IosDeviceInfo iosInfo = await deviceInfo.iosInfo;
      deviceName = iosInfo.name;
      deviceModel = iosInfo.model;
      deviceVersion = iosInfo.systemVersion;
      osVersion = iosInfo.systemName;
      osSDKVersion = iosInfo.systemVersion;
    }
    versionName = packageInfo.version;
    versionNumber = packageInfo.buildNumber;

    _dataStorage.deviceInfo = DeviceInfo(
      deviceId: manufacturerId,
      deviceName: deviceName,
      deviceModel: deviceModel,
      deviceVersion: deviceVersion,
      osVersion: osVersion,
      versionName: versionName,
      versionNumber: versionNumber,
      osSDKVersion: osSDKVersion,
    );
  }

}