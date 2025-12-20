import 'package:logging/logging.dart';

abstract class LoggingType {
  Logger get logger;
}

extension LoggingSpawner on LoggingType {
  Logger newLogger(String name) => Logger('${logger.fullName}.$name');
  Logger detachedLogger(String name) => Logger.detached(name);
}

// Mixin for backend logging
mixin LoggerMixin implements LoggingType {
  @override
  Logger get logger => Logger('Logger - $runtimeType');
}

// Mixin for UI logging
mixin UiLoggerMixin implements LoggingType {
  @override
  Logger get logger => Logger('UILogger - $runtimeType');
}
