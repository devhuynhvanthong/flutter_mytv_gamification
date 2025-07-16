import 'package:b2c_mytv_gamification_flutter/repositorys/controller/app_controller.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/model/base_response/base_response.dart';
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
      bool isShowLoading = false,
      Function(BaseResponse<T?>)? onFailed,
      Function()? onFinally,
      Function(Exception?      error)? onError,
      bool isShowError = true}) async {
    if (isShowLoading) {
      AppController.showLoading();
    }
    await apiService.postRequester<T>(path,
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

}
