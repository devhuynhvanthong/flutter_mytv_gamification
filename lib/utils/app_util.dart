import 'dart:developer';

import 'package:b2c_mytv_gamification_flutter/ext/app_ext.dart';
import 'package:flutter/cupertino.dart';
import 'package:intl/intl.dart';

class AppUtils {
  AppUtils._();

  static int _offsetTime = 0;

  static String _mServerTime = "";

  static set mServerTime(String time) {
    _mServerTime = time;
    _offsetTime = _calcOffsetTime(time);
  }

  static String get mServerTime => _mServerTime;

  static int _calcOffsetTime(String serverTime) {
    if (serverTime.isEmpty) {
      return 0;
    }

    try {
      // Parse server time (format: "yyyy-MM-dd HH:mm:ss")
      final dateFormat = DateFormat("yyyy-MM-dd HH:mm:ss");
      final parsedTime = dateFormat.parse(serverTime);
      final serverTimeMillis = parsedTime.millisecondsSinceEpoch;

      // Get elapsed realtime (using MethodChannel for Android)
      final elapsedRealtime = DateTime.now().millisecondsSinceEpoch;

      return serverTimeMillis - elapsedRealtime;
    } catch (e) {
      log('Error parsing time: $e');
      return 0;
    }
  }

  static int getCurrentTime() {
    return DateTime.now().millisecondsSinceEpoch + _offsetTime;
  }

  static int? convertTimeToMillis(String time, {String format = "HH:mm"}) {
    try {
      final dateFormat = DateFormat(format);
      final parsedDate = dateFormat.parse(time);
      return parsedDate.millisecondsSinceEpoch;
    } catch (e) {
      return null;
    }
  }

  static String parseDuration(String? duration) {
    final durationInt = duration?.toInt();
    if (durationInt == null) return "";
    if (durationInt / 60 > 60) {
      final hour = (durationInt / 60 / 60).toInt();
      final minute = ((durationInt / 60) % 60).toInt();
      final second = durationInt % 60;
      return "$hour:$minute:$second";
    } else {
      final minute = (durationInt / 60).toInt();
      final second = durationInt % 60;
      return "$minute:$second";
    }
  }

  static int? convertDateToInt(String? dateTime,
      {String format = "yyyy-MM-dd HH:mm:ss"}) {
    if (dateTime == null) return null;
    try {
      final dateFormat = DateFormat(format, Intl.getCurrentLocale());
      final parsedDate = dateFormat.parse(dateTime);
      return parsedDate.millisecondsSinceEpoch;
    } catch (e) {
      return null;
    }
  }

  static double getScreenWidth(BuildContext context) =>
      MediaQuery.of(context).size.width;

  static String? getContentId(String? newsUrl) {
    try {
      if (newsUrl == null) return null;
      final uri = Uri.parse(newsUrl);
      final newsId = uri.queryParameters["news_id"];
      return newsId;
    } catch (e) {
      return null;
    }
  }

  static String timeAgoInVietnamese(int? time) {
    if(time == null) return "";

    final now = DateTime.now();
    final difference = now.difference(DateTime.fromMillisecondsSinceEpoch(time));

    final seconds = difference.inSeconds;
    final minutes = difference.inMinutes;
    final hours = difference.inHours;
    final days = difference.inDays;

    if (seconds < 60) {
      return '${seconds >= 0 ? seconds : 0} giây trước';
    } else if (minutes < 60) {
      return '$minutes phút trước';
    } else if (hours < 24) {
      return '$hours giờ trước';
    } else if (days == 1) {
      return 'hôm qua';
    } else if (days < 7) {
      return '$days ngày trước';
    } else if (days < 30) {
      return '${(days / 7).floor()} tuần trước';
    } else if (days < 365) {
      return '${(days / 30).floor()} tháng trước';
    } else {
      return '${(days / 365).floor()} năm trước';
    }
  }
}
