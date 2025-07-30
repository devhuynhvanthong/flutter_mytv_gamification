import 'dart:async';
import 'dart:developer' show log;
import 'dart:math' show min;

import 'package:b2c_mytv_gamification_flutter/l10n/generated/app_localizations.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/controller/app_controller.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/controller/game_controller.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/controller/popup_controller.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/data/app_assets.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/data/data_store.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/data/routes.dart';
import 'package:b2c_mytv_gamification_flutter/repositorys/style/app_color.dart';
import 'package:b2c_mytv_gamification_flutter/state_management/splash_state/splash_bloc.dart';
import 'package:b2c_mytv_gamification_flutter/state_management/splash_state/splash_event.dart';
import 'package:b2c_mytv_gamification_flutter/state_management/splash_state/splash_state.dart';
import 'package:b2c_mytv_gamification_flutter/widget/background_screen/background_screen.dart';
import 'package:b2c_mytv_gamification_flutter/widget/seek_bar/seek_bar_wiget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<StatefulWidget> createState() {
    return _SplashScreenState();
  }
}

class _SplashScreenState extends State<SplashScreen>
    with AutomaticKeepAliveClientMixin {
  Timer? _timer;
  final DataStorage _dataStorage = GetIt.instance.get<DataStorage>();
  final GameController _gameController = GetIt.instance.get<GameController>();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      AppController.exitActionBar();

      int tickUnit = 100;
      double maxTime = (tickUnit * 15) / 10;
      AppLocalizations localizations = AppLocalizations.of(context)!;

      _gameController.isInitData.addListener(() {
        _gameController.pushLogDNative("isInitData addListener| ${_dataStorage.isActive()}");
        if(_dataStorage.isActive()) {
          context.read<SplashBloc>().add(FetchInitData());
        }
      });

      _gameController.pushLoadedFrame();

      _timer = Timer.periodic(Duration(milliseconds: tickUnit), (timer) {
        SplashState state = context.read<SplashBloc>().state;
        Duration currentPosition = state.currentPosition;
        if(state.isErrorApi == true) {
          return _timer?.cancel();
        }
        if (timer.tick >= maxTime) {
          if(_dataStorage.isLoadedMiniGame()) {
            context.go(Routes.homeScreen);
          } else {
            PopupController.showPopupMessage(
                context, localizations.validate_error_api);
          }
          return _timer?.cancel();
        }
        if (currentPosition >= Duration(seconds: 100)) {
          log("----SplashScreen: context.go(Routes.homeScreen)");
          context.go(Routes.homeScreen);
          return timer.cancel();
        }

        context
            .read<SplashBloc>()
            .add(IncreaseCurrentPosition(Duration(seconds: 1)));
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _gameController.isInitData.dispose();
    AppController.enterActionBar();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    double width = MediaQuery.of(context).size.width;
    double size = width * 0.3;
    double paddingHorizontalSeekbar = width * 0.13;

    return Scaffold(
      body: BackgroundScreen(
        child: Container(
          width: double.infinity,
          height: double.infinity,
          alignment: Alignment.center,
          child: BlocListener<SplashBloc, SplashState>(
              listener: (BuildContext context, SplashState state) {
                if (state.isErrorApi == true) {
                  _timer?.cancel();
                }
              },
              child: BlocSelector<SplashBloc, SplashState, Duration>(
                selector: (state) => state.currentPosition,
                builder: (BuildContext blocContext, currentPosition) {
                  Duration max = Duration(seconds: 100);
                  double percent = (currentPosition.inMilliseconds * 100) /
                      max.inMilliseconds;
                  return Column(
                    spacing: 10,
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(AppAssets.icWheel, width: size, height: size),
                      Padding(
                        padding: EdgeInsets.symmetric(
                            horizontal: paddingHorizontalSeekbar),
                        child: SeekBarWidget(
                            currentPosition:
                            currentPosition > max ? max : currentPosition),
                      ),
                      Text("${min(100, percent.toInt())}%",
                          style: TextStyle(
                              color: AppColor.textSplashScreen,
                              fontSize: 20.sp))
                    ],
                  );
                },
              )),
        ),
      ),
    );
  }

  @override
  bool get wantKeepAlive => true;
}
