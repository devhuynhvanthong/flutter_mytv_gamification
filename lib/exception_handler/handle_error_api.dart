import 'package:b2c_mytv_gamification_flutter/l10n/generated/app_localizations.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/controller/popup_controller.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/data/api_result_code.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/enum/enum_popup_success_game.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/model/base_response/base_response.dart';
import 'package:b2c_mytv_gamification_flutter/router/router_config.dart';
import 'package:flutter/cupertino.dart';

abstract class HandleResponseApi {
  @protected
  BuildContext? navigationContext() {
    BuildContext? contextNavigation = rootKey.currentContext;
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
    PopupController.showPopupMessage(
        rootContext, message ?? localizations.validate_error_api);
  }

  @protected
  void handleResponse<T>(BaseResponse<T?> response,
      {required bool isShowError,
      required VoidCallback onSuccess,
      Function(BaseResponse<T?>)? onFailed,
      required VoidCallback onFinally,
      required VoidCallback onRetry,
      required bool isReAuthenticate}) {
    bool isShowErrorLocal = false;
    bool isShowErrorGame = false;
    switch (response.result) {
      case ResultCode.success:
        onSuccess();
        break;
      case ResultCode.errorAuthed20:
      case ResultCode.errorAuthed21:
      case ResultCode.errorAuthed22:
      case ResultCode.errorAuthed23:
        isShowErrorLocal = true;
        reAuthedApp();
        break;
      case ResultCode.errorAuthedGame:
        reAuthenticate(
            onError: () {
              logout();
              onFinally();
            },
            onRetry: onRetry);
        return;
      case ResultCode.errorEndTurn:
        isShowErrorLocal = true;
        isShowErrorGame = true;
        PopupController.showPopupSuccessGame(
            type: EnumPopupSuccessGame.turnEnds);
        break;
      case ResultCode.deleteDevice:
        isShowErrorLocal = true;
        isShowErrorGame = true;
        _handleDeleteDevice(response.message);
        break;
      default:
        isShowErrorLocal = true;
    }
    if ((isShowErrorLocal) && onFailed != null) {
      onFailed(response);
    }

    onFinally();

    if (isShowErrorLocal && isShowError && !isShowErrorGame) {
      handleErrorApi(response.message);
    }
  }

  @protected
  void logout();

  @protected
  void reAuthedApp();

  @protected
  Future<void> reAuthenticate(
      {int countReAuthed = 0,
      required VoidCallback onError,
      required VoidCallback onRetry});

  void _handleDeleteDevice(String? message) {
    BuildContext? rootContext = navigationContext();
    if (rootContext == null) {
      return logout();
    }

    AppLocalizations localizations = AppLocalizations.of(rootContext)!;
    PopupController.showPopupDeleteDevice(rootContext,
        message: message ?? localizations.validate_error_api, onLogin: logout);
  }
}
