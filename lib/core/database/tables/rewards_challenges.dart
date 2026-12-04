import 'package:drift/drift.dart';

class RewardsChallenges extends Table {
  TextColumn get id => text()();

  TextColumn get title => text()();

  TextColumn get description => text().nullable()();

  TextColumn get type => text()();

  IntColumn get currentProgress => integer().withDefault(const Constant(0))();

  IntColumn get targetProgress => integer()();

  IntColumn get rewardPoints => integer()();

  TextColumn get imageAsset => text()();

  IntColumn get sortOrder => integer().withDefault(const Constant(0))();

  @override
  Set<Column> get primaryKey => {id};
}
