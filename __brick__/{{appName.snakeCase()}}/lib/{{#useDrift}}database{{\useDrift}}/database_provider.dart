import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:{{appName.snakeCase()}}/database/app_database.dart';

part 'database_provider.g.dart';

/// Keep-alive Drift database for the app lifetime; closed on provider dispose.
@Riverpod(keepAlive: true)
AppDatabase appDatabase(Ref ref) {
  final db = AppDatabase.defaults();
  ref.onDispose(db.close);
  return db;
}
