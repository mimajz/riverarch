import 'dart:io';
import 'package:mason/mason.dart';

Future<void> run(HookContext context) async {
  final progress = context.logger.progress('Installing packages');

  // Go to the plugin directory
  final appName = context.vars['appName'] as String?;
  if (appName == null) {
    progress.fail('App name is required');
    return;
  }
  final appNameSnakeCase = appName.snakeCase;
  var currentDir = Directory.current;
  var appDir = Directory('${currentDir.path}/${appNameSnakeCase}');
  if (!appDir.existsSync()) {
    progress.fail('App directory not found: ${appDir.path}');
  }
  Directory.current = appDir;

  // Run `flutter packages get` after generation.
  var result = await Process.run('flutter', ['packages', 'get']);

  if (result.exitCode != 0) {
    progress.fail('flutter packages get failed: ${result.stderr}');
    return;
  } else {
    progress.complete('flutter packages get completed');
  }

  // build_runner 2.16+ deletes conflicting outputs by default.
  // The old --delete-conflicting-outputs flag is ignored.
  result = await Process.run('dart', ['run', 'build_runner', 'build']);

  if (result.exitCode != 0) {
    progress.fail('build_runner build failed: ${result.stderr}');
    return;
  } else {
    progress.complete('build_runner build completed');
  }

  // Run `flutter pub run flutter_launcher_icons:main`
  result = await Process.run(
      'flutter', ['pub', 'run', 'flutter_launcher_icons:main']);

  if (result.exitCode != 0) {
    progress.fail('flutter_launcher_icons:main failed: ${result.stderr}');
  } else {
    progress.complete('flutter_launcher_icons:main completed');
  }

  // Run `flutter pub run flutter_native_splash:create`
  result = await Process.run(
      'flutter', ['pub', 'run', 'flutter_native_splash:create']);

  if (result.exitCode != 0) {
    progress.fail('flutter_native_splash:create failed: ${result.stderr}');
  } else {
    progress.complete('flutter_native_splash:create completed');
  }

  // Run `flutter pub run slang`
  result = await Process.run('flutter', ['pub', 'run', 'slang']);

  if (result.exitCode != 0) {
    progress.fail('slang failed: ${result.stderr}');
  } else {
    progress.complete('slang completed');
  }
}
