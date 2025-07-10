import 'package:b2c_app_htv_phone_flutter/router/router_config.dart';
import 'package:b2c_app_htv_phone_flutter/state_management/app_state/app_bloc.dart';
import 'package:b2c_app_htv_phone_flutter/state_management/app_state/app_event.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';

class AppController {
  AppController._privateConstructor();

  static void showLoading() {
    rootKey.currentContext?.read<AppBloc>().add(ShowLoading(true));
  }

  static void dismissLoading() {
    rootKey.currentContext?.read<AppBloc>().add(ShowLoading(false));
  }

  static Future<void> setupEnv() async {
    final initialRoute =
        WidgetsBinding.instance.platformDispatcher.defaultRouteName;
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
    await SystemChrome.setEnabledSystemUIMode(
      SystemUiMode.immersiveSticky,
    );
  }

  static void enterActionBar({bool isBottomBar = true}) async {
    Future.delayed(Duration(milliseconds: 250), () {
      SystemChrome.setEnabledSystemUIMode(
        SystemUiMode.edgeToEdge,
        overlays: [SystemUiOverlay.top, SystemUiOverlay.bottom],
      );
    });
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
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.dark,
        systemNavigationBarColor: Colors.black,
      ),
    );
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
}
