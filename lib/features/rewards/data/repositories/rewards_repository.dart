import 'package:drift/drift.dart';
import 'package:jdonuts/core/database/app_database.dart' as db;
import 'package:jdonuts/features/auth/domain/entities/member.dart';
import 'package:jdonuts/features/auth/domain/repositories/auth_repository.dart';

class RewardsData {
  const RewardsData({required this.member, required this.challenges});

  final Member? member;
  final List<db.RewardsChallenge> challenges;
}

class RewardsRepository {
  RewardsRepository(this._database, this._authRepository);

  final db.AppDatabase _database;
  final AuthRepository _authRepository;

  Future<RewardsData> getRewardsData() async {
    final member = await _authRepository.getCurrentMember();

    final challenges = await (_database.select(
      _database.rewardsChallenges,
    )..orderBy([(table) => OrderingTerm.asc(table.sortOrder)])).get();

    return RewardsData(member: member, challenges: challenges);
  }
}
