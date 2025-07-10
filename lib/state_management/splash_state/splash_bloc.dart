import 'dart:async';
import 'dart:io';

import 'package:android_id/android_id.dart';
import 'package:b2c_app_htv_phone_flutter/base/state/base_bloc.dart';
import 'package:b2c_app_htv_phone_flutter/di/get_it_setup.dart';
import 'package:b2c_app_htv_phone_flutter/repositorys/controller/app_controller.dart';
import 'package:b2c_app_htv_phone_flutter/repositorys/data/data_store.dart';
import 'package:b2c_app_htv_phone_flutter/repositorys/data/urls.dart';
import 'package:b2c_app_htv_phone_flutter/repositorys/model/authed/authed.dart';
import 'package:b2c_app_htv_phone_flutter/repositorys/model/device_info/device_info.dart';
import 'package:b2c_app_htv_phone_flutter/repositorys/model/mini_game/mini_game.dart';
import 'package:b2c_app_htv_phone_flutter/repositorys/model/profile/profile.dart';
import 'package:b2c_app_htv_phone_flutter/services/secure_storage.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:package_info_plus/package_info_plus.dart';

import 'splash_event.dart';
import 'splash_state.dart';

class SplashBloc extends BaseBloc<SplashEvent, SplashState> {
  SplashBloc() : super(SplashState()) {
    on<FetchInitData>(_initData);
    on<FetchGeneralToken>(_fetchGeneralToken);
    on<IncreaseCurrentPosition>(_increaseCurrentPosition);
    on<FetchMiniListGame>(_fetchMiniListGame);
  }

  final DataStorage _dataStorage = GetIt.instance.get<DataStorage>();
  final SessionManager _sessionManager = GetIt.instance.get<SessionManager>();

  void _increaseCurrentPosition(
      IncreaseCurrentPosition event, Emitter<SplashState> emit) {
    if (state.currentPosition.inSeconds < 100) {
      emit(state.copyWith(
          currentPosition: state.currentPosition + event.duration));
    }
  }

  Future<void> _fetchMiniListGame(
      FetchMiniListGame event, Emitter<SplashState> emit) async {
    return postRequester(Urls.initGameStore,
        isShowLoading: false,
        fromJsonT: (obj) => MiniGame.fromJson(obj as Map<String, dynamic>),
        onSuccess: (response) {
          if(response == null) return;

          _dataStorage.miniGame = response.copyWith(popupTimes: 3);
          emit(state.copyWith(
              isGoToHome: true,
              currentPosition: state.currentPosition + Duration(seconds: 30)));
        });
  }

  Future<void> _fetchGeneralToken(
      FetchGeneralToken event, Emitter<SplashState> emit) async {
    return postRequester(Urls.generateAuthed,
        isShowLoading: false,
        isReAuthenticate: false,
        fromJsonT: (obj) => Authed.fromJson(obj as Map<String, dynamic>),
        onSuccess: (response) {
          _sessionManager.authed = response;
          emit(state.copyWith(
              currentPosition: state.currentPosition + Duration(seconds: 30)));
          add(FetchMiniListGame());
        });
  }

  Future<void> _initData(FetchInitData event, Emitter<SplashState> emit) async {
    await AppController.setupEnv();
    await _setupDeviceInfo();
    await _setUpSession();
    add(FetchGeneralToken());
  }

  Future<void> _setUpSession() async {
    SessionManager sessionManager = GetIt.instance.get<SessionManager>();
    DataStorage dataStorage = GetIt.instance.get<DataStorage>();
    final initialRoute =
        WidgetsBinding.instance.platformDispatcher.defaultRouteName;
    final uri = Uri.parse(initialRoute);
    final deviceId = uri.queryParameters['deviceId'] ?? "5887058";
    final memberId = uri.queryParameters['memberId'] ?? "36555278";
    final profileId = uri.queryParameters['profileId'] ?? "1";
    final manufacturerId = uri.queryParameters['manufacturerId'] ?? "424343372a17e860";
    final accessToken = uri.queryParameters['accessToken'];
    sessionManager.setAccessToken(accessToken ??
        "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ0eXBlIjowLCJpcCI6IjExNS43Ny4yMzAuMTQ1IiwibWFudWZhY3R1cmVyX2lkIjoiNDI0MzQzMzcyYTE3ZTg2MCIsImV4cGlyZSI6MTc1MjI0NzA4OSwiYm9keSI6Ik1VTFRJU0NSRUVOLS1FQ08tLTM2NTU1Mjc4LS00MjQzNDMzNzJhMTdlODYwIiwiaWF0IjoxNzUyMTU3MDg5fQ.YY_2iJMw8moqZ3eUQ86FiTif-QRSAAH3liuZKvq28UA");
    dataStorage.deviceInfo.deviceId = manufacturerId;
    dataStorage.profile = Profile(
      deviceId: deviceId,
      memberId: memberId,
      profileId: profileId,
    );
  }

  Future<void> _setupDeviceInfo() async {
    DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
    PackageInfo packageInfo = await PackageInfo.fromPlatform();

    String deviceId;
    String deviceName;
    String deviceModel;
    String deviceVersion;
    String osVersion;
    String versionName;
    String versionNumber;
    String osSDKVersion;

    if (Platform.isAndroid) {
      AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
      deviceId = await AndroidId().getId() ?? "unknown";
      deviceName = "${androidInfo.manufacturer} ${androidInfo.model}";
      deviceModel = androidInfo.model;
      deviceVersion = androidInfo.version.release;
      osSDKVersion = androidInfo.version.sdkInt.toString();
      osVersion = androidInfo.version.release;
    } else {
      IosDeviceInfo iosInfo = await deviceInfo.iosInfo;
      deviceId = iosInfo.identifierForVendor ?? "unknown";
      deviceName = iosInfo.name;
      deviceModel = iosInfo.model;
      deviceVersion = iosInfo.systemVersion;
      osVersion = iosInfo.systemName;
      osSDKVersion = iosInfo.systemVersion;
    }
    versionName = packageInfo.version;
    versionNumber = packageInfo.buildNumber;

    _dataStorage.deviceInfo = DeviceInfo(
      deviceId: deviceId,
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
