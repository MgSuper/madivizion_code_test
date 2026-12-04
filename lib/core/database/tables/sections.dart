import 'package:drift/drift.dart';

class Sections extends Table {
  TextColumn get id => text()();

  TextColumn get title => text()();

  TextColumn get type => text()();

  IntColumn get sortOrder => integer().withDefault(const Constant(0))();

  BoolColumn get isActive => boolean().withDefault(const Constant(true))();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
