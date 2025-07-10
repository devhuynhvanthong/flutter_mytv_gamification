import 'dart:async';
import 'dart:developer';
import 'dart:math' show min;

import 'package:b2c_app_htv_phone_flutter/repositorys/controller/app_controller.dart';
import 'package:b2c_app_htv_phone_flutter/repositorys/controller/popup_controller.dart';
import 'package:b2c_app_htv_phone_flutter/repositorys/data/app_assets.dart';
import 'package:b2c_app_htv_phone_flutter/repositorys/data/routes.dart';
import 'package:b2c_app_htv_phone_flutter/repositorys/enum/enum_popup_success_game.dart';
import 'package:b2c_app_htv_phone_flutter/repositorys/style/app_color.dart';
import 'package:b2c_app_htv_phone_flutter/state_management/splash_state/splash_bloc.dart';
import 'package:b2c_app_htv_phone_flutter/state_management/splash_state/splash_event.dart';
import 'package:b2c_app_htv_phone_flutter/state_management/splash_state/splash_state.dart';
import 'package:b2c_app_htv_phone_flutter/widget/seek_bar/seek_bar_wiget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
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

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      AppController.exitActionBar();
      _timer = Timer.periodic(Duration(milliseconds: 100), (timer) {
        SplashState state = context.read<SplashBloc>().state;
        Duration currentPosition = state.currentPosition;
        if (currentPosition >= Duration(seconds: 100)) {
          timer.cancel();

          bool isGoToHome = state.isGoToHome == true;
          if (isGoToHome) {
            context.go(Routes.homeScreen);
          }
          return;
        }
        context
            .read<SplashBloc>()
            .add(IncreaseCurrentPosition(Duration(seconds: 1)));
      });

      context.read<SplashBloc>().add(FetchInitData());
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    AppController.enterActionBar();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    double width = MediaQuery.of(context).size.width;
    double size = width * 0.3;
    double paddingHorizontalSeekbar = width * 0.13;
    log("----build");

    return MultiBlocListener(
      listeners: [
        BlocListener<SplashBloc, SplashState>(
          listenWhen: (previous, current) => current.isGoToHome != previous.isGoToHome,
            listener: (BuildContext blocContext, SplashState state) {
          log("----BlocListener: $state");
        })
      ],
      child: Scaffold(
        body: Container(
          width: double.infinity,
          height: double.infinity,
          alignment: Alignment.center,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Image.asset(AppAssets.imgBackground),
              BlocSelector<SplashBloc, SplashState, Duration>(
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
              )
            ],
          ),
        ),
      ),
    );
  }

  @override
  bool get wantKeepAlive => true;
}
