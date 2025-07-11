import 'package:b2c_mytv_gamification_flutter/repositorys/style/app_color.dart';
import 'package:flutter/material.dart';

class SeekBarWidget extends StatelessWidget {
  const SeekBarWidget(
      {super.key,
      required this.currentPosition,
      this.onChangeStart,
      this.onChangeEnd,
      this.onChanged,
      this.height});

  final Duration currentPosition;
  final ValueChanged<double>? onChangeStart;
  final ValueChanged<double>? onChangeEnd;
  final ValueChanged<double>? onChanged;
  final double? height;

  @override
  Widget build(BuildContext context) {
    return SliderTheme(
        data: SliderTheme.of(context).copyWith(
            trackHeight: height ?? 15,
            thumbShape: RoundSliderThumbShape(enabledThumbRadius: 0)),
        child: SizedBox(
          width: double.infinity,
          height: (height ?? 15) * 2,
          child: Slider(
            activeColor: AppColor.activeSeekbar,
            inactiveColor: AppColor.inactiveSeekbar,
            value: currentPosition.inMilliseconds.toDouble(),
            onChangeStart: (value) {
              if (onChangeStart != null) {
                onChangeStart!(value);
              }
            },
            onChangeEnd: (value) {
              if (onChangeEnd != null) {
                onChangeEnd!(value);
              }
            },
            max: Duration(seconds: 100).inMilliseconds.toDouble(),
            onChanged: (value) {
              if (onChanged != null) {
                onChanged!(value);
              }
            },
          ),
        ));
  }
}
