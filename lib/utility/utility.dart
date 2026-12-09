import 'dart:developer' as developer;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

void cprint(dynamic data, {String? errorIn, String? event, String? label, StackTrace? stackTrace}) {
  if (kDebugMode) {
    if (errorIn != null) {
      print('****************************** error ******************************');
      developer.log('[${label ?? "Error"}]', time: DateTime.now(), error: data, stackTrace: stackTrace, name: errorIn);
      print('****************************** error ******************************');
    } else if (data != null) {
      developer.log(data, time: DateTime.now(), name: label ?? "Log");
    }
    if (event != null) {
      Utility.logEvent(event, parameter: {});
    }
  }
}

class Utility {

  static void logEvent(String event, {Map<String, dynamic>? parameter}) {
    kReleaseMode ? developer.log("message") : cprint("[EVENT]: $event");
  }

  static void debugLog(String log, {dynamic param = ""}) {
    final String time = DateFormat("mm:ss:mmm").format(DateTime.now());
    cprint("[$time][Log]: $log, $param");
  }

  static Locale getLocale(BuildContext context) {
    return Localizations.localeOf(context);
  }
}