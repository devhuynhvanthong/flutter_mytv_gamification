import 'package:b2c_app_htv_phone_flutter/repositorys/controller/app_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';

import '../../services/api_service.dart';
import 'base_event.dart';
import 'base_state.dart';

abstract class BaseBloc<Event extends BaseEvent, State extends BaseState>
    extends Bloc<Event, State> {
  BaseBloc(super.initialState);

  @protected
  final ApiService apiService = GetIt.instance<ApiService>();

  @protected
  Future<void> postRequester<T>(String path,
      {Map<String, dynamic>? queryParameters,
      Map<String, dynamic>? data,
      isReAuthenticate = true,
      required T Function(Object?) fromJsonT,
      required Function(T? response) onSuccess,
      bool isShowLoading = true,
      Function()? onFailed,
      Function()? onFinally,
      Function(Exception error)? onError,
      bool isShowError = true}) async {
    if (isShowLoading) {
      AppController.showLoading();
    }
    return apiService.postRequester<T>(path,
        fromJsonT: fromJsonT,
        isReAuthenticate: isReAuthenticate,
        queryParameters: queryParameters,
        data: data,
        isShowError: isShowError,
        onSuccess: onSuccess,
        onFailed: onFailed, onFinally: () {
      if (isShowLoading) {
        AppController.dismissLoading();
        if (onFinally != null) onFinally();
      }
    }, onError: onError);
  }

  @protected
  Future<void> getRequester<T>(String path,
      {Map<String, dynamic>? queryParameters,
      required T Function(Object?) fromJsonT,
      Map<String, dynamic>? data,
      isReAuthenticate = true,
      required Function(T? response) onSuccess,
      bool isShowLoading = true,
      Function()? onFailed,
      Function()? onFinally,
      Function(Exception error)? onError,
      bool isShowError = true}) async {
    if (isShowLoading) {
      AppController.showLoading();
    }
    return apiService.getRequest(path,
        fromJsonT: fromJsonT,
        data: data,
        isReAuthenticate: isReAuthenticate,
        isShowError: isShowError,
        queryParameters: queryParameters,
        onSuccess: onSuccess,
        onFailed: onFailed, onFinally: () {
      if (isShowLoading) {
        AppController.dismissLoading();
      }
      if (onFinally != null) onFinally();
    }, onError: onError);
  }
}
