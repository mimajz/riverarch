import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
{{#useHive}}import 'package:hive_ce/hive.dart';{{/useHive}}
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:{{appName.snakeCase()}}/app.dart';
import 'package:{{appName.snakeCase()}}/config/providers.dart';
{{#useHive}}import 'package:{{appName.snakeCase()}}/hive/hive_registrar.g.dart';{{/useHive}}
import 'package:{{appName.snakeCase()}}/localization/translations.g.dart';
import 'package:{{appName.snakeCase()}}/logging/app_logger.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:timezone/data/latest.dart';
import 'package:timezone/timezone.dart';

Future<void> main() async {
  // Run the app in guarded zone (for catching async errors)
  await runZonedGuarded<Future<void>>(
    () async {
      // ensure that the Flutter SkyEngine has fully initialized before the
      // runZoneGuarded declaration
      final widgetBindings = WidgetsFlutterBinding.ensureInitialized();
      FlutterNativeSplash.preserve(widgetsBinding: widgetBindings);

      await LocaleSettings.useDeviceLocale();

      // Initialize timezone data for scheduling
      initializeTimeZones();

      final currentTimeZone = await FlutterTimezone.getLocalTimezone();
      final localTimeZone = getLocation(currentTimeZone.identifier);
      setLocalLocation(localTimeZone);

      debugPrint('Local timezone: ${localTimeZone.name}');

      // init Logging
      initLog();

      // to catch flutter sdk framework errors
      FlutterError.onError = (FlutterErrorDetails details) async {
        if (kDebugMode) {
          // In development mode simply print to console.
          FlutterError.dumpErrorToConsole(details);
        } else {
          // In production mode report to the application zone to report to
          // app exceptions provider. We do not need this in Profile mode.
          if (kReleaseMode) {
            Zone.current.handleUncaughtError(
              details.exception,
              details.stack ?? StackTrace.current,
            );
          }
        }
      };

      final sharedPreferences = await SharedPreferences.getInstance();
{{#useHive}}
      final appDocumentDir = await getApplicationDocumentsDirectory();

      // Initialize Hive with the app's documents directory
      Hive
        ..init(appDocumentDir.path)
        ..registerAdapters();
{{/useHive}}
      await Future<void>.delayed(const Duration(seconds: 3));
      FlutterNativeSplash.remove();
      // Run the app
      runApp(
        ProviderScope(
          overrides: [
            // Override the default SharedPreferences instance
            sharedPreferencesProvider.overrideWithValue(sharedPreferences),
          ],
          observers: const [
            // if (kDebugMode) _ProviderLogger(),
          ],
          child: TranslationProvider(child: const MainApp()),
        ),
      );
    },
    (error, stack) {
      // Error handling
      appLogger.severe(error, error, stack);
    },
  );
}
