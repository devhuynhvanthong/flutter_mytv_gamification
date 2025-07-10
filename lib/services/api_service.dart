import 'dart:convert';
import 'dart:developer';
import 'dart:ui';

import 'package:b2c_app_htv_phone_flutter/exception_handler/handle_error_api.dart';
import 'package:b2c_app_htv_phone_flutter/repositorys/data/data_store.dart';
import 'package:b2c_app_htv_phone_flutter/repositorys/data/urls.dart';
import 'package:b2c_app_htv_phone_flutter/repositorys/model/authed/authed.dart';
import 'package:b2c_app_htv_phone_flutter/repositorys/model/device_info/device_info.dart';
import 'package:b2c_app_htv_phone_flutter/services/app_store.dart';
import 'package:b2c_app_htv_phone_flutter/services/secure_storage.dart';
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
  final AppStoreManager _appStoreManager = GetIt.instance<AppStoreManager>();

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

    if (_dataStorage.authed != null) {
      map.addAll({
        "device_id": _dataStorage.authed?.deviceId,
        "member_id": _dataStorage.authed?.memberId,
        "profile_id": _dataStorage.authed?.profileId,
      });
    }

    return map;
  }

  Map<String, dynamic> get _mQueryDefaults => {
        "req_id": _dataStorage.getRequestId(),
      };

  Future<Map<String, String>> _mHeaderDefault() async {
    Map<String, String> map = {
      "Content-Type": "application/x-www-form-urlencoded",
    };

    String? session = await _sessionManager.getAccessToken(true);
    if (session != null) {
      map.addAll({"Authorization": session});
    }
    return map;
  }

  final LogInterceptor _interceptor = LogInterceptor(
    // Log request
    request: true,
    // Log body của request
    requestBody: true,
    // Log header của request
    requestHeader: true,
    // Log body của response
    responseBody: true,
    // Không cần log header response
    responseHeader: false,
    // Log lỗi nếu có
    error: true,
  );

  Future<Dio> get _dioBaseService async => Dio(BaseOptions(
        queryParameters: _mQueryDefaults,
        baseUrl: _environment.getBaseUrl(),
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
        headers: await _mHeaderDefault(),
      ))
        ..interceptors.add(_interceptor);

  Future<void> getRequest<T>(String path,
      {Map<String, dynamic>? queryParameters,
      required T Function(Object?) fromJsonT,
      Map<String, dynamic>? data,
      bool? isReAuthenticate,
      required Function(T? response) onSuccess,
      Function()? onFailed,
      Function()? onFinally,
      Function(Exception error)? onError,
      bool isShowError = true}) async {
    Dio dio = await _dioBaseService;
    final String key = DateTime.now().millisecondsSinceEpoch.toString();
    try {
      final queryParametersLocal = queryParameters ?? {};
      queryParametersLocal.addAll(mParamDefaults());
      queryParametersLocal.addAll(_mQueryDefaults);
      String logStart =
          "Start Request: $key ========= ${dio.options.baseUrl}$path =========\n"
          "-- Method: GET\n\n"
          "-- Headers Default:";
      dio.options.headers.forEach((key, value) {
        logStart += "\n\t\t\t+ $key: $value";
      });
      logStart += "\n\n-- Query parameters: $queryParametersLocal\n"
          "-- Data: $data";
      log(logStart);
      Response response = await dio.get(path,
          queryParameters: queryParametersLocal, data: data);
      final baseResponse = BaseResponse.fromJson(response.data, fromJsonT);
      handleResponse(baseResponse,
          isShowError: isShowError,
          isReAuthenticate: isReAuthenticate ?? true, onSuccess: () {
        onSuccess(baseResponse.data);
      }, onFinally: () {
        if (onFinally != null) {
          onFinally();
        }
      });

      log("End Request: $key ========= ${dio.options.baseUrl}$path =========\n\n"
          "-- Response Success:\n${jsonEncode(response.data)}\n\n"
          "================== END POST REQUEST ==================");
    } catch (error) {
      log("End Request: $key ========= ${dio.options.baseUrl}$path =========\n"
          "-- Error:\n$error\n"
          "========= END POST REQUEST =========");
      if (onFinally != null) {
        onFinally();
      }
      if (isShowError) {
        handleErrorApi();
      }
      if (error is Exception && onError != null) {
        onError(error);
      }
    }
  }

  Future<void> postRequester<T>(String path,
      {Map<String, dynamic>? queryParameters,
      Map<String, dynamic>? data,
      bool? isReAuthenticate,
      required T Function(Object?) fromJsonT,
      required Function(T? response) onSuccess,
      Function()? onFailed,
      Function()? onFinally,
      Function(Exception error)? onError,
      bool isShowError = true}) async {
    Dio dio = await _dioBaseService;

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
      logStart += "\n\n-- Query parameters: $queryParametersLocal\n"
          "-- Data: $dataLocal";

      log(logStart);
      Response response = await dio.post(path,
          queryParameters: queryParametersLocal, data: dataLocal);
      final baseResponse = BaseResponse.fromJson(response.data, fromJsonT);
      log("End Request: $key ========= ${dio.options.baseUrl}$path =========\n\n"
          "-- Response Success:\n${jsonEncode(response.data)}\n\n"
          "========= END POST REQUEST =========");
      handleResponse(baseResponse,
          isShowError: isShowError,
          isReAuthenticate: isReAuthenticate ?? true, onSuccess: () {
        onSuccess(baseResponse.data);
      }, onFinally: () {
        if (onFinally != null) {
          onFinally();
        }
      });
    } catch (error) {
      log("End Request: $key ========= ${dio.options.baseUrl}$path =========\n"
          "-- Error:\n$error\n"
          "========= END POST REQUEST =========");
      if (onFinally != null) {
        onFinally();
      }
      if (isShowError) {
        handleErrorApi();
      }
      if (error is Exception && onError != null) {
        onError(error);
      }
    }
  }

  @override
  Future<void> reAuthenticate(
      {int countReAuthed = 1, required VoidCallback onError}) async {
    void checkReAuthenticate() {
      if (countReAuthed < 3) {
        reAuthenticate(countReAuthed: countReAuthed - 1, onError: onError);
      } else {
        onError();
      }
    }

    await postRequester(Urls.generateAuthed,
        fromJsonT: (obj) => Authed.fromJson(obj as Map<String, dynamic>),
        isReAuthenticate: false,
        isShowError: false,
        onSuccess: (response) {
          String accessToken = response?.session ?? "";
          if (response == null || accessToken.isEmpty) {
            return checkReAuthenticate();
          }
          _sessionManager.setAccessToken(accessToken);
          _appStoreManager.setAuthedData(response);
          _dataStorage.authed = response;
        },
        onError: (error) {
          checkReAuthenticate();
        },
        onFinally: () {
          checkReAuthenticate();
        });
  }

  @override
  void cleanData() {
    _dataStorage.reset();
    _appStoreManager.reset();
    _sessionManager.clean();
  }
}
