import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

part 'app_database.g.dart';

/// Example starter table — replace or extend with your own schema.
class TodoItems extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get title => text().withLength(min: 1, max: 200)();
  BoolColumn get isDone => boolean().withDefault(const Constant(false))();
}

@DriftDatabase(tables: [TodoItems])
class AppDatabase extends _$AppDatabase {
  // Keeping a custom constructor is useful for unit tests (e.g. in-memory).
  AppDatabase(super.e);

  /// Default Flutter opener via drift_flutter (documents directory on native).
  AppDatabase.defaults() : super(driftDatabase(name: 'app_db'));

  @override
  int get schemaVersion => 1;
}
