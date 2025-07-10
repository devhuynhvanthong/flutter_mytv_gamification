import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../../repositorys/controller/app_controller.dart';
import '../../repositorys/enum/enum_domain_type.dart';
import '../../services/api_service.dart';
import 'base_event.dart';

abstract class BasePagingBloc<Event extends BaseEvent,
    State extends PagingState> extends Bloc<Event, State> {
  BasePagingBloc(super.initialState);

  @protected
  final ApiService apiService = GetIt.instance<ApiService>();

  @protected
  Future<T?> getRequester<T>(String path,
      {EnumDomainType domainType = EnumDomainType.baseService,
        Map<String, dynamic>? queryParameters,
        required T Function(Object?) fromJsonT,
        Map<String, dynamic>? data,
        required Function(T? response) onSuccess,
        Function()? onFailed,
        Function()? onFinally,
        Function(Exception error)? onError,
        bool isShowError = true}) async {

    late final T? response;

    await apiService.getRequest(path,
        domainType: domainType,
        fromJsonT: fromJsonT,
        data: data,
        queryParameters: queryParameters,
        onSuccess: (data) {
          response = data;
          onSuccess(data);
        },
        onFailed: onFailed, onFinally: () {
          if (onFinally != null) onFinally();
        }, onError: onError);

    return response;
  }

  @protected
  Future<void> postRequester<T>(String path,
      {EnumDomainType domainType = EnumDomainType.baseService,
        Map<String, dynamic>? queryParameters,
        Map<String, dynamic>? data,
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
        domainType: domainType,
        fromJsonT: fromJsonT,
        queryParameters: queryParameters,
        data: data,
        onSuccess: onSuccess,
        onFailed: onFailed, onFinally: () {
          if (isShowLoading) {
            AppController.dismissLoading();
            if (onFinally != null) onFinally();
          }
        }, onError: onError);
  }

}
