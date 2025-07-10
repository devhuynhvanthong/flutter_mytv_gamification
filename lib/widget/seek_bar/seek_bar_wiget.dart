import 'package:flutter/material.dart';

class SeekBarWidget extends StatelessWidget {
  const SeekBarWidget(
      {super.key,
      required this.currentPosition,
      this.onChangeStart,
      this.onChangeEnd,
      this.max,
      this.onChanged});

  final ValueNotifier<Duration> currentPosition;
  final ValueChanged<double>? onChangeStart;
  final ValueChanged<double>? onChangeEnd;
  final ValueNotifier<Duration>? max;
  final ValueChanged<double>? onChanged;

  @override
  Widget build(BuildContext context) {
    bool isMaxNotNull = max != null;
    return SliderTheme(
        data: SliderTheme.of(context).copyWith(
            trackHeight: 3,
            thumbShape: RoundSliderThumbShape(enabledThumbRadius: 6)),
        child: SizedBox(
          width: double.infinity,
          height: 30,
          child: ValueListenableBuilder(
            valueListenable: currentPosition,
            builder: (_, currentValue, __) {

              return Slider(
                activeColor: Color(0xFF1584D4),
                inactiveColor: Colors.grey.shade700,
                value:
                    isMaxNotNull ? currentValue.inMilliseconds.toDouble() : 100,
                onChangeStart: (value) {
                  if (onChangeStart != null && isMaxNotNull) {
                    onChangeStart!(value);
                  }
                },
                onChangeEnd: (value) {
                  if (onChangeEnd != null && isMaxNotNull) {
                    onChangeEnd!(value);
                  }
                },
                max: max?.value.inMilliseconds.toDouble() ?? 100,
                onChanged: (value) {
                  if (onChanged != null && isMaxNotNull) {
                    onChanged!(value);
                  }
                },
              );
            },
          ),
        ));
  }
}
