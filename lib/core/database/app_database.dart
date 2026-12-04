import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:jdonuts/core/database/tables/members.dart';
import 'package:jdonuts/core/database/tables/products.dart';

part 'app_database.g.dart';

@DriftDatabase(tables: [Members, Products])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(driftDatabase(name: 'jdonuts'));

  @override
  int get schemaVersion => 1;
}
