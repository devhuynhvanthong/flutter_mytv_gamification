import 'package:b2c_mytv_gamification_flutter/router/router_config.dart';
import 'package:b2c_mytv_gamification_flutter/state_management/app_state/app_bloc.dart';
import 'package:b2c_mytv_gamification_flutter/state_management/app_state/app_event.dart';
import 'package:b2c_mytv_gamification_flutter/state_management/home_state/home_bloc.dart';
import 'package:b2c_mytv_gamification_flutter/state_management/home_state/home_event.dart';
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

  static void updateCountTurn(int? countTurn) {
    rootKey.currentContext?.read<HomeBloc>().add(UpdateCountTurn(countTurn));
  }

  static Future<void> setupEnv(String? env) async {
    final isStaging = env == "staging";
    String pathPrefix = "assets/env";
    String path = "$pathPrefix/pro.env";
    if (isStaging) {
      return await dotenv.load(fileName: "$pathPrefix/.env");
    }
    await dotenv.load(fileName: path);
  }

  static void exitActionBar({bool isBottomBar = true}) async {
    await SystemChrome.setEnabledSystemUIMode(
      SystemUiMode.immersiveSticky,
    );
  }

  static void enterActionBar({bool isBottomBar = true}) async {
    await SystemChrome.setEnabledSystemUIMode(
      SystemUiMode.edgeToEdge,
      overlays: [SystemUiOverlay.top, SystemUiOverlay.bottom],
    );
  }

  static Future<void> setupPortrait() async {
    await SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
    SystemChrome.setEnabledSystemUIMode(
      SystemUiMode.immersiveSticky,
      overlays: [SystemUiOverlay.top, SystemUiOverlay.bottom],
    );
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.black,
        statusBarIconBrightness: Brightness.light,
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
