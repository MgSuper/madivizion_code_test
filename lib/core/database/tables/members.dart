import 'package:drift/drift.dart';

class Members extends Table {
  IntColumn get id => integer().autoIncrement()();

  TextColumn get phone => text().unique()();

  TextColumn get firstName => text()();

  TextColumn get lastName => text().nullable()();

  DateTimeColumn get dateOfBirth => dateTime()();

  IntColumn get points => integer().withDefault(const Constant(0))();

  TextColumn get tier => text().withDefault(const Constant('bronze'))();

  DateTimeColumn get createdAt => dateTime()();
}
