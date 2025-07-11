import 'dart:async';
import 'dart:developer';

import 'package:b2c_mytv_gamification_flutter/utils/extension/app_ext.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TimeLineWidget extends StatefulWidget {
  const TimeLineWidget({super.key, this.initialValue});

  final DateTime? initialValue;

  @override
  State<StatefulWidget> createState() {
    return _TimeLineWidgetState();
  }
}

class _TimeLineWidgetState extends State<TimeLineWidget> {
  final ValueNotifier<Duration> _timeNotifier = ValueNotifier(Duration.zero);
  late Timer _timer;

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      DateTime? initData = widget.initialValue ?? DateTime.now();
      log("--------time line: initState ${_timeNotifier.value}");
      _timeNotifier.value = Duration(
          hours: initData.hour,
          minutes: initData.minute,
          seconds: initData.second);
      _timer = Timer.periodic(const Duration(seconds: 1), (timeItem) {
        _timeNotifier.value = _timeNotifier.value + Duration(seconds: 1);
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    log("--------time line: build ${_timeNotifier.value}");
    return ValueListenableBuilder(
        valueListenable: _timeNotifier,
        builder: (_, time, __) {
          return Text(
              time != Duration.zero ? time.inSeconds.convertToTime() : "00:00",
              style: TextStyle(fontSize: 14.sp, color: Colors.white));
        });
  }
}
