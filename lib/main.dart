import 'dart:io';

import 'package:android_id/android_id.dart';
import 'package:b2c_app_htv_phone_flutter/common_widget/loading/loading_widget.dart';
import 'package:b2c_app_htv_phone_flutter/di/get_it_setup.dart';
import 'package:b2c_app_htv_phone_flutter/repositorys/controller/app_controller.dart';
import 'package:b2c_app_htv_phone_flutter/repositorys/data/data_store.dart';
import 'package:b2c_app_htv_phone_flutter/repositorys/model/device_info/device_info.dart';
import 'package:b2c_app_htv_phone_flutter/repositorys/style/app_color.dart';
import 'package:b2c_app_htv_phone_flutter/router/router_config.dart';
import 'package:b2c_app_htv_phone_flutter/state_management/app_state/app_bloc.dart';
import 'package:b2c_app_htv_phone_flutter/state_management/app_state/app_state.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get_it/get_it.dart';
import 'package:package_info_plus/package_info_plus.dart';

import 'l10n/generated/app_localizations.dart';

final Stopwatch appStopwatch = Stopwatch()..start();

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await _setupConfigPreparation();

  runApp(MultiBlocProvider(providers: [
    BlocProvider<AppBloc>(create: (_) => AppBloc()),
  ], child: AppInitializer()));
}

class AppInitializer extends StatefulWidget {
  const AppInitializer({super.key});

  @override
  State<StatefulWidget> createState() {
    return _AppInitializer();
  }
}

class _AppInitializer extends State<AppInitializer>
    with AutomaticKeepAliveClientMixin {

  @override
  Widget build(BuildContext context) {
    super.build(context);

    return ScreenUtilInit(
        minTextAdapt: true,
        splitScreenMode: true,
        child: MaterialApp.router(
            theme: ThemeData(
                useMaterial3: true,
                scaffoldBackgroundColor: Colors.black,
                colorScheme: ColorScheme.fromSeed(
                  seedColor: Colors.black,
                  brightness: Brightness.dark,
                  surface: Colors.black,
                ).copyWith(surface: Colors.black),
                navigationBarTheme: NavigationBarThemeData(
                  backgroundColor: AppColor.colorBottomNavigationBar,
                  labelBehavior: NavigationDestinationLabelBehavior.alwaysHide,
                  indicatorColor: Colors.transparent,
                )),
            routerConfig: routerConfig,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            locale: const Locale('vi'),
            debugShowCheckedModeBanner: false,
            builder: (context, child) {
              return Scaffold(
                  body: SafeArea(
                      child: Stack(children: [
                child ?? SizedBox.shrink(),
                BlocSelector<AppBloc, AppState, bool>(
                  selector: (state) => state.isShowLoading,
                  builder: (context, isShowLoading) {
                    if (isShowLoading) {
                      FocusScope.of(context).unfocus();
                      return LoadingProgressIndicator();
                    }
                    return const SizedBox.shrink();
                  },
                ),
              ])));
            }));
  }

  @override
  bool get wantKeepAlive => true;
}

Future<void> _setupConfigPreparation() async {
  await AppController.setupEnv();
  configureDependencies();
  await _setupDeviceInfo();
  AppController.setupPortrait();
}

Future<void> _setupDeviceInfo() async {
  DataStorage dataStorage = GetIt.instance.get<DataStorage>();

  DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
  PackageInfo packageInfo = await PackageInfo.fromPlatform();

  String deviceId;
  String deviceName;
  String deviceModel;
  String deviceVersion;
  String osVersion;
  String versionName;
  String versionNumber;
  String osSDKVersion;

  if (Platform.isAndroid) {
    AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
    deviceId = await AndroidId().getId() ?? "unknown";
    deviceName = "${androidInfo.manufacturer} ${androidInfo.model}";
    deviceModel = androidInfo.model;
    deviceVersion = androidInfo.version.release;
    osSDKVersion = androidInfo.version.sdkInt.toString();
    osVersion = androidInfo.version.release;
  } else {
    IosDeviceInfo iosInfo = await deviceInfo.iosInfo;
    deviceId = iosInfo.identifierForVendor ?? "unknown";
    deviceName = iosInfo.name;
    deviceModel = iosInfo.model;
    deviceVersion = iosInfo.systemVersion;
    osVersion = iosInfo.systemName;
    osSDKVersion = iosInfo.systemVersion;
  }
  versionName = packageInfo.version;
  versionNumber = packageInfo.buildNumber;

  dataStorage.deviceInfo = DeviceInfo(
    deviceId: deviceId,
    deviceName: deviceName,
    deviceModel: deviceModel,
    deviceVersion: deviceVersion,
    osVersion: osVersion,
    versionName: versionName,
    versionNumber: versionNumber,
    osSDKVersion: osSDKVersion,
  );
}
