import 'dart:developer';

import 'package:flutter/foundation.dart';
import 'package:logging/logging.dart';

final appLogger = Logger('App');

void initLog() {
  hierarchicalLoggingEnabled = true;

  if (kReleaseMode) {
    recordStackTraceAtLevel = Level.WARNING;
    appLogger.level = Level.WARNING;

    //TODO: log to diagnostics provider
    return;
  }

  recordStackTraceAtLevel = Level.ALL;
  appLogger.level = Level.ALL;

  Logger.root.onRecord.listen((record) {
    // if (record.error != null && record.stackTrace != null) {
    //   log('${record.time}: ${record.loggerName} [${record.level.name}]: ${record.message} error: ${record.error} exception: ${record.stackTrace}');
    // } else if (record.error != null) {
    //   log('${record.time}: ${record.loggerName} [${record.level.name}]: ${record.message} error: ${record.error}');
    // } else {
    log(
      '${record.time}: ${record.loggerName} [${record.level.name}]: ${record.message}',
    );
    // }
  });

  // DevLogAppender(formatter: const ColorFormatter()).attachToLogger(Logger.root);
}
