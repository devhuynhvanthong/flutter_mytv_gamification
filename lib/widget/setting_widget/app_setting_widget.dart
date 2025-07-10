import 'dart:async';

import 'package:b2c_app_htv_phone_flutter/base/player_controller.dart';
import 'package:b2c_app_htv_phone_flutter/state_management/settings/setting_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppSettingWidget extends StatelessWidget {
  const AppSettingWidget({super.key, required this.playerController});

  final PlayerController playerController;

  @override
  Widget build(BuildContext context) {
    Timer? hideTimer;
    double positionStart = 0;
    double sizeSeekbar = 100;
    return ValueListenableBuilder(
      valueListenable: playerController.isFullScreen,
      builder: (_, isFullScreen, __) {
        return Visibility(
            visible: isFullScreen,
            child: Stack(
              children: [
                Container(
                    width: double.infinity,
                    height: double.infinity,
                    padding: EdgeInsets.all(30),
                    alignment: Alignment.topCenter,
                    child: BlocBuilder<AppSettingCubit, double?>(
                      builder: (_, ratioWidth) {
                        hideTimer?.cancel();
                        hideTimer =
                            Timer.periodic(const Duration(seconds: 3), (timer) {
                          context.read<AppSettingCubit>().resetValue();
                        });
                        return Visibility(
                            visible: ratioWidth != null,
                            child: Container(
                              width: double.infinity,
                              padding: EdgeInsets.symmetric(horizontal: 0.25.sw),
                              height: double.infinity,
                              alignment: Alignment.topCenter,
                              child: Container(
                                height: 20,
                                alignment: Alignment.topCenter,
                                child: SliderTheme(
                                  data: SliderTheme.of(context).copyWith(
                                      trackHeight: 5,
                                      thumbShape: RoundSliderThumbShape(enabledThumbRadius: 0)),
                                  child: Slider(
                                      value: (ratioWidth ?? 0) * sizeSeekbar,
                                      max: sizeSeekbar,
                                      min: 0,
                                      activeColor: Color(0xFF1584D4),
                                      inactiveColor: Colors.grey.shade700,
                                      onChanged: (_){}),
                                ),
                              ),
                            ));
                      },
                    )),
                Row(children: [
                  Expanded(
                    child: GestureDetector(onVerticalDragStart: (value) {
                      positionStart = value.localPosition.dy;
                    }, onVerticalDragEnd: (_) {
                      context.read<AppSettingCubit>().saveBrightness();
                    }, onVerticalDragUpdate: (value) {
                      double positionEnd = value.localPosition.dy;
                      double distance = (positionStart - positionEnd).abs();
                      double ratio = distance / sizeSeekbar;
                      if (positionStart > positionEnd) {
                        context
                            .read<AppSettingCubit>()
                            .increaseBrightness(ratio);
                      } else {
                        context
                            .read<AppSettingCubit>()
                            .reduceBrightness(ratio);
                      }
                    }),
                  ),
                  Expanded(
                    child: GestureDetector(onVerticalDragStart: (value) {
                      positionStart = value.localPosition.dy;
                    }, onVerticalDragEnd: (_) {
                      context.read<AppSettingCubit>().saveVolume();
                    }, onVerticalDragUpdate: (value) {
                      double positionEnd = value.localPosition.dy;
                      double distance = (positionStart - positionEnd).abs();
                      double ratio = distance / sizeSeekbar;
                      if (positionStart > positionEnd) {
                        context
                            .read<AppSettingCubit>()
                            .increaseVolume(ratio);
                      } else {
                        context
                            .read<AppSettingCubit>()
                            .reduceVolume(ratio);
                      }
                    }),
                  ),
                ])
              ],
            ));
      },
    );
  }
}
