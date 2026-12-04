import 'package:drift/drift.dart';

class Banners extends Table {
  TextColumn get id => text()();

  TextColumn get title => text().nullable()();

  TextColumn get subtitle => text().nullable()();

  TextColumn get imageAsset => text()();

  IntColumn get sortOrder => integer().withDefault(const Constant(0))();

  BoolColumn get isActive => boolean().withDefault(const Constant(true))();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
