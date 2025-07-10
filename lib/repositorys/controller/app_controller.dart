import 'package:b2c_app_htv_phone_flutter/repositorys/style/app_theme.dart';
import 'package:b2c_app_htv_phone_flutter/state_management/app_state/app_bloc.dart';
import 'package:b2c_app_htv_phone_flutter/state_management/app_state/app_event.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';

import '../../router/router_config.dart';
import '../../widget/notification/popup_cofirm.dart';

class AppController {
  AppController._privateConstructor();

  static void showLoading() {
    navigatorKey.currentContext?.read<AppBloc>().add(ShowLoading(true));
  }

  static void dismissLoading() {
    navigatorKey.currentContext?.read<AppBloc>().add(ShowLoading(false));
  }

  static Future<void> setupEnv() async {
    final initialRoute = WidgetsBinding.instance.platformDispatcher.defaultRouteName;
    final uri = Uri.parse(initialRoute);
    final isStaging = uri.queryParameters['env'] == "staging";
    String pathPrefix = "assets/env";
    String path = "$pathPrefix/pro.env";
    if (isStaging) {
      dotenv.load(fileName: "$pathPrefix/.env");
    }
    dotenv.load(fileName: path);
  }

  static void exitActionBar({bool isBottomBar = true}) async {
    if (isBottomBar) {
      navigatorKey.currentContext?.read<AppBloc>().add(SetActionBar(false));
    }
    await SystemChrome.setEnabledSystemUIMode(
      SystemUiMode.immersiveSticky,
    );
  }

  static void enterActionBar({bool isBottomBar = true}) async {
    if (isBottomBar) {
      navigatorKey.currentContext?.read<AppBloc>().add(SetActionBar(true));
    }
    Future.delayed(Duration(milliseconds: 250), () {
      SystemChrome.setEnabledSystemUIMode(
        SystemUiMode.edgeToEdge,
        overlays: [SystemUiOverlay.top, SystemUiOverlay.bottom],
      );
    });
  }

  static void enterFullScreen(
      {bool isBottomBar = true, bool isRotateScreen = false}) {
    exitActionBar(isBottomBar: isBottomBar);
    if (isRotateScreen) {
      Future.delayed(Duration(milliseconds: 250), () {
        setupLandscape();
      });
    }
  }

  static void setupLandscape() async {
    await SystemChrome.setPreferredOrientations([
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
  }

  static void setupPortrait() async {
    await SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
    SystemChrome.setEnabledSystemUIMode(
      SystemUiMode.edgeToEdge,
      overlays: [SystemUiOverlay.top, SystemUiOverlay.bottom],
    );
  }

  static void exitFullScreen({isRotatePortrait = true, bool isBottomBar = true}) {
    if (isRotatePortrait) {
      setupPortrait();
    }
    if (isBottomBar) {
      Future.delayed(Duration(milliseconds: 500), () {
        enterActionBar(isBottomBar: isBottomBar);
      });
    }
  }

  static void showToast(String msg,
      {Toast toastLength = Toast.LENGTH_SHORT,
      ToastGravity gravity = ToastGravity.BOTTOM}) {
    Fluttertoast.showToast(
        msg: msg,
        backgroundColor: Colors.white24,
        toastLength: toastLength,
        gravity: gravity,
        textColor: Colors.white,
        timeInSecForIosWeb: 1,
        fontSize: 16.sp);
  }


  static Future<T?> showBottomSheet<T>(BuildContext context, Widget widget,
      {bool isFullScreen = false}) async {
    return showModalBottomSheet<T>(
        context: context,
        backgroundColor: Colors.transparent,
        isScrollControlled: isFullScreen,
        builder: (BuildContext context) {
          return widget;
        });
  }

  static void showDialogConfirm(BuildContext context,
      {required String msg, required VoidCallback onConfirm}) {
    showDialog<void>(
        barrierDismissible: false,
        context: context,
        builder: (contextCurrent) {
          return Dialog(
              backgroundColor: Colors.grey,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppTheme.radiusDefault)),
              child: PopupConfirm(
                msg: msg,
                onConfirm: onConfirm,
              ));
        });
  }
}
