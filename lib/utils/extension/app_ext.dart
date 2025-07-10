import 'package:b2c_app_htv_phone_flutter/l10n/generated/app_localizations.dart';
import 'package:b2c_app_htv_phone_flutter/repositorys/enum/enum_format.dart';
import 'package:flutter/cupertino.dart';
import 'package:intl/intl.dart';

extension StringFormat on String {

  String maxLength(int maxLength, {bool overFlow = true}) {
    if (length > maxLength) {
      return '${substring(0, maxLength - 3)}${overFlow ? '...' : ''}';
    } else {
      return this;
    }
  }

  String format(List<dynamic> args) {
    var result = this;
    for (final arg in args) {
      result = result.replaceFirst('%s', arg.toString());
    }
    return result;
  }

  String formatDateTo(EnumDateFormat formatOutput) {
    if (isEmpty) return this;

    final possibleFormats = [
      'yyyy-MM-dd',
      'dd-MM-yyyy',
      'MM/dd/yyyy',
      'yyyy/MM/dd',
      'yyyyMMdd',
      'dd/MM/yyyy',
      'dd.MM.yyyy',
      'yyyy-MM-ddTHH:mm:ss',
      'yyyy-MM-dd HH:mm:ss',
      "EEE, dd MMM yyyy HH:mm:ss 'GMT'", // ex: "Wed, 06 Sep 2023 10:00:00 GMT"
    ];

    for (final format in possibleFormats) {
      try {
        final date = DateFormat(format).parseStrict(this);
        return DateFormat(formatOutput.value).format(date);
      } catch (_) {
        continue;
      }
    }
    return this;
  }
}

extension IntExtension on int? {
  String convertToTimeUnit(BuildContext context) {
    AppLocalizations localizations = AppLocalizations.of(context)!;
    if (this == null) return localizations.format_ss(0);
    Duration duration = Duration(seconds: this!);
    int hours = duration.inHours;
    int minutes = duration.inMinutes.remainder(60);
    int seconds = duration.inSeconds.remainder(60);

    final buffer = StringBuffer();

    if (hours > 0) {
      buffer.write(localizations.format_hh(hours));
    }
    buffer.write(' ${localizations.format_mm(minutes)} ${localizations.format_ss(seconds)}');
    return buffer.toString().trim();
  }

  String convertToTime() {
    if (this == null) return "00:00";
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    Duration duration = Duration(seconds: this!);
    int hours = duration.inHours;
    int minutes = duration.inMinutes.remainder(60);
    int seconds = duration.inSeconds.remainder(60);

    final buffer = StringBuffer();

    if (hours > 0) {
      buffer.write("${twoDigits(hours)}:");
    }
    buffer.write("${twoDigits(minutes)}:${twoDigits(seconds)}");
    return buffer.toString().trim();
  }
}

extension DurationExtension on Duration {
  String convertToTime() {
    if (this == Duration.zero) return "00:00";
    return inSeconds.convertToTime();
  }
}