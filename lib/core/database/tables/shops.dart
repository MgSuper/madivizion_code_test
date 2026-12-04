import 'package:drift/drift.dart';

class Shops extends Table {
  TextColumn get id => text()();

  TextColumn get name => text()();

  TextColumn get address => text()();

  TextColumn get imageAsset => text()();

  IntColumn get sortOrder => integer().withDefault(const Constant(0))();

  BoolColumn get isActive => boolean().withDefault(const Constant(true))();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
