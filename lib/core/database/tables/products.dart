import 'package:drift/drift.dart';

class Products extends Table {
  TextColumn get id => text()();

  TextColumn get productCode => text().withDefault(const Constant(''))();

  TextColumn get name => text()();

  TextColumn get description => text()();

  RealColumn get price => real()();

  TextColumn get category => text()();

  TextColumn get imageAsset => text()();

  BoolColumn get isAvailable => boolean().withDefault(const Constant(true))();

  BoolColumn get isNew => boolean().withDefault(const Constant(false))();

  IntColumn get discountPercent => integer().nullable()();

  IntColumn get sortOrder => integer().withDefault(const Constant(0))();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
