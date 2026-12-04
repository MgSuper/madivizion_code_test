import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:jdonuts/core/database/tables/banners.dart';
import 'package:jdonuts/core/database/tables/members.dart';
import 'package:jdonuts/core/database/tables/products.dart';
import 'package:jdonuts/core/database/tables/rewards_challenges.dart';
import 'package:jdonuts/core/database/tables/sections.dart';
import 'package:jdonuts/core/database/tables/shops.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [Members, Products, Banners, Sections, Shops, RewardsChallenges],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(driftDatabase(name: 'jdonuts'));

  @override
  int get schemaVersion => 3;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onUpgrade: (migrator, from, to) async {
      if (from < 2) {
        // Add new columns to the existing Products table.
        await migrator.addColumn(products, products.productCode);
        await migrator.addColumn(products, products.isNew);
        await migrator.addColumn(products, products.discountPercent);

        // Create new Home data tables.
        await migrator.createTable(banners);
        await migrator.createTable(sections);
        await migrator.createTable(shops);
      }
      if (from < 3) {
        await migrator.createTable(rewardsChallenges);
      }
    },
  );
}
