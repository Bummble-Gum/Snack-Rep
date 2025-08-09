import 'dart:developer';

import 'package:flutter/foundation.dart';

class Logger {
  final String name;

  Logger({ required this.name });

  void logInfo(String message) {
    _log('[INFO] $name: $message');
  }

  void logError(Object error, StackTrace? stackTrace) {
    if (stackTrace == null) {
      _log('[ERROR]: $error');
    } else {
      _log('[ERROR]: $error $stackTrace');
    }
  }

  void logWarning(String message) {
    _log('[WARN] $name: $message');
  }

  void _log(message) {
    if (kDebugMode || kDebugMode && kIsWeb) {
      log(message);
    }
  }
}