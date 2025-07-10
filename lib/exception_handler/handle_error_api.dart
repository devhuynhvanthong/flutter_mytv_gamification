import 'package:b2c_app_htv_phone_flutter/exception_handler/pop_error/popup_error.dart';
import 'package:b2c_app_htv_phone_flutter/l10n/generated/app_localizations.dart';
import 'package:b2c_app_htv_phone_flutter/repositorys/data/api_result_code.dart';
import 'package:b2c_app_htv_phone_flutter/repositorys/data/routes.dart';
import 'package:b2c_app_htv_phone_flutter/repositorys/model/base_response/base_response.dart';
import 'package:b2c_app_htv_phone_flutter/router/router_config.dart';
import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';

abstract class HandleResponseApi extends PopupError {
  @protected
  BuildContext? navigationContext() {
    BuildContext? contextNavigation = navigatorKey.currentContext;
    if (contextNavigation != null) {
      return Navigator.of(contextNavigation, rootNavigator: true).context;
    }

    return null;
  }

  @protected
  void handleErrorApi([String? message]) {
    BuildContext? rootContext = navigationContext();
    if (rootContext == null) {
      return;
    }
    AppLocalizations localizations = AppLocalizations.of(rootContext)!;
    showPopupError(rootContext, message ?? localizations.validate_error_api);
  }

  @protected
  void handleResponse<T>(BaseResponse response,
      {required bool isShowError,
      required VoidCallback onSuccess,
      required VoidCallback onFinally,
      required bool isReAuthenticate}) {
    bool isShowErrorLocal = false;
    switch (response.result) {
      case ResultCode.success:
        onSuccess();
        break;
      case ResultCode.errorAuthed20:
      case ResultCode.errorAuthed21:
      case ResultCode.errorAuthed22:
      case ResultCode.errorAuthed23:
        reAuthenticate(onError: _logout);
        onFinally();
        return;
      case ResultCode.deleteDevice:
        _handleDeleteDevice(response.message);
        break;
      default:
        isShowErrorLocal = true;
    }
    onFinally();

    if (isShowErrorLocal && isShowError) {
      handleErrorApi(response.message);
    }
  }

  void _logout() {
    BuildContext? rootContext = navigationContext();
    if (rootContext == null) {
      return;
    }
    cleanData();
    rootContext.go(Routes.splashScreen);
  }

  @protected
  void cleanData();

  @protected
  Future<void> reAuthenticate(
      {int countReAuthed = 0, required VoidCallback onError});

  void _handleDeleteDevice(String? message) {
    BuildContext? rootContext = navigationContext();
    if (rootContext == null) {
      return _logout();
    }

    cleanData();
    AppLocalizations localizations = AppLocalizations.of(rootContext)!;
    showPopupDeleteDevice(rootContext,
        message: message ?? localizations.validate_error_api, onLogin: _logout);
  }
}
