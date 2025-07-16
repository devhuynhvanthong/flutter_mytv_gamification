import 'dart:convert';
import 'dart:developer';
import 'dart:ui';

import 'package:b2c_mytv_gamification_flutter/exception_handler/handle_error_api.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/controller/game_controller.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/data/data_store.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/data/urls.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/model/authed/authed.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/model/device_info/device_info.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/model/profile/profile.dart';
import 'package:b2c_mytv_gamification_flutter/services/secure_storage.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';

import '../repositorys/model/base_response/base_response.dart';
import '../utils/environment.dart';

@LazySingleton()
class ApiService extends HandleResponseApi {
  final EnvironmentApp _environment = GetIt.instance<EnvironmentApp>();
  final DataStorage _dataStorage = GetIt.instance<DataStorage>();
  final SessionManager _sessionManager = GetIt.instance<SessionManager>();
  final GameController _gameController = GetIt.instance<GameController>();

  Map<String, String?> mParamDefaults() {
    DeviceInfo deviceInfo = _dataStorage.deviceInfo;

    Map<String, String?> map = {
      "manufacturer_id": deviceInfo.deviceId,
      "device_name": deviceInfo.deviceName,
      "version_name": deviceInfo.versionName,
      "device_model": deviceInfo.deviceModel,
      "os_sdk": deviceInfo.osSDKVersion,
      "os_version": deviceInfo.osVersion,
      "version_number": deviceInfo.versionNumber,
      "device_type": _environment.getDeviceType(),
      "platform": _environment.getPlatForm(),
    };

    Profile? profile = _dataStorage.profile;
    if (profile != null) {
      map.addAll({
        "device_id": profile.deviceId,
        "member_id": profile.memberId,
        "profile_id": profile.profileId,
      });
    }
    Authed? authed = _sessionManager.authed;
    String? userHashCode = authed?.userHashCode?.trim();
    String? tokenGame = authed?.tokenGame?.trim();
    if (authed != null && userHashCode != null && tokenGame != null) {
      map.addAll({
        "userHashCode": Uri.encodeComponent(userHashCode),
        "tokenGame": Uri.encodeComponent(tokenGame),
      });
    }

    return map;
  }

  Map<String, dynamic> get _mQueryDefaults => {
    "req_id": _dataStorage.getRequestId(),
  };

  Map<String, String> _mHeaderDefault() {
    Map<String, String> map = {
      "Content-Type": "application/x-www-form-urlencoded",
    };

    String session = _sessionManager.getAccessToken(true);
    map.addAll({"Authorization": session});

    return map;
  }

  final LogInterceptor _interceptor = LogInterceptor(
    request: true,
    requestBody: true,
    requestHeader: true,
    responseBody: true,
    responseHeader: false,
    error: true,
  );

  Dio get _dioBaseService => Dio(BaseOptions(
    queryParameters: _mQueryDefaults,
    baseUrl: _environment.getBaseUrl(),
    connectTimeout: const Duration(seconds: 60),
    receiveTimeout: const Duration(seconds: 60),
    headers: _mHeaderDefault(),
  ))
    ..interceptors.add(_interceptor);

  Future<void> postRequester<T>(String path,
      {Map<String, dynamic>? queryParameters,
        Map<String, dynamic>? data,
        bool? isReAuthenticate,
        required T Function(Object?) fromJsonT,
        required Function(T? response) onSuccess,
        Function(BaseResponse<T?>)? onFailed,
        Function()? onFinally,
        Function(Exception? error)? onError,
        bool isShowError = true}) async {
    Dio dio = _dioBaseService;

    final String key = DateTime.now().millisecondsSinceEpoch.toString();
    try {
      final dataLocal = data ?? {};
      dataLocal.addAll(mParamDefaults());

      final queryParametersLocal = _mQueryDefaults;
      if (queryParameters != null) {
        queryParametersLocal.addAll(queryParameters);
      }
      String logStart =
          "Start Request: $key ========= ${dio.options.baseUrl}$path =========\n"
          "-- Method: POST\n\n"
          "-- Headers Default:";
      dio.options.headers.forEach((key, value) {
        logStart += "\n\t\t\t+ $key: $value";
      });
      logStart += "\n\n-- Query parameters: ${Uri(queryParameters: queryParametersLocal).query}\n"
          "-- Data: ${Uri(queryParameters: dataLocal).query}";

      _gameController.pushLogDNative(logStart);
      log(logStart);
      Response response = await dio.post(path,
          queryParameters: queryParametersLocal, data: dataLocal);
      final baseResponse = BaseResponse.fromJson(response.data, fromJsonT);
      String logEnd = "End Request: $key ========= ${dio.options.baseUrl}$path =========\n\n"
          "-- Response Success:\n${jsonEncode(response.data)}\n\n"
          "========= END POST REQUEST =========";
      _gameController.pushLogDNative(logEnd);
      log(logEnd);
      handleResponse(baseResponse,
          isShowError: isShowError,
          onFailed: onFailed,
          onRetry: () {
            postRequester(path,
                queryParameters: queryParameters,
                data: data,
                isReAuthenticate: isReAuthenticate,
                fromJsonT: fromJsonT,
                onSuccess: onSuccess,
                onFinally: onFinally,
                onFailed: onFailed,
                onError: onError,
                isShowError: isShowError);
          },
          isReAuthenticate: isReAuthenticate ?? true, onSuccess: () {
            onSuccess(baseResponse.data);
          }, onFinally: () {
            if (onFinally != null) {
              onFinally();
            }
          });
    } catch (error) {
      String logEndError = "End Request: $key ========= ${dio.options.baseUrl}$path =========\n"
          "-- Error:\n$error\n"
          "========= END POST REQUEST =========";
      _gameController.pushLogENative(logEndError);
      log(logEndError);
      if (onFinally != null) {
        onFinally();
      }
      if (isShowError) {
        handleErrorApi();
      }
      if (onError != null) {
        if(error is Exception) {
          onError(error);
        }
        onError(null);
      }
    }
  }

  @override
  Future<void> reAuthenticate(
      {int countReAuthed = 1,
        required VoidCallback onError,
        required VoidCallback onRetry}) async {
    void checkReAuthenticate() {
      if (countReAuthed < 3) {
        Future.delayed(const Duration(microseconds: 150)).then((value) => {
          reAuthenticate(
              countReAuthed: countReAuthed + 1,
              onError: onError,
              onRetry: onRetry)
        });
      } else {
        onError();
      }
    }

    await postRequester(Urls.generateAuthed,
        fromJsonT: (obj) => Authed.fromJson(obj as Map<String, dynamic>),
        isReAuthenticate: false,
        isShowError: false,
        data: {
          "reauthen ": "1",
        },
        onSuccess: (response) {
          String accessToken = response?.tokenGame ?? "";
          if (response == null || accessToken.isEmpty) {
            return checkReAuthenticate();
          }
          _sessionManager.authed = response;
          onRetry();
        },
        onError: (error) {
          checkReAuthenticate();
        },
        onFailed: (_) {
          checkReAuthenticate();
        });
  }

  @override
  void logout() {
    _gameController.pushCloseGame();
  }

  @override
  void reAuthedApp() {
    _gameController.pushAppAuthed();
  }
}
