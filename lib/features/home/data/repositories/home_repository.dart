import 'package:drift/drift.dart';
import 'package:jdonuts/core/database/app_database.dart' as db;
import 'package:jdonuts/features/auth/domain/entities/member.dart';
import 'package:jdonuts/features/auth/domain/repositories/auth_repository.dart';

class HomeData {
  const HomeData({
    required this.member,
    required this.products,
    required this.banners,
    required this.sections,
    required this.shops,
  });

  final Member? member;
  final List<db.Product> products;
  final List<db.Banner> banners;
  final List<db.Section> sections;
  final List<db.Shop> shops;
}

class HomeRepository {
  HomeRepository(this._database, this._authRepository);

  final db.AppDatabase _database;
  final AuthRepository _authRepository;

  Future<HomeData> getHomeData() async {
    final member = await _authRepository.getCurrentMember();

    final List<db.Product> products =
        await (_database.select(_database.products)
              ..where((table) => table.isAvailable.equals(true))
              ..orderBy([(table) => OrderingTerm.asc(table.sortOrder)]))
            .get();

    final List<db.Banner> banners =
        await (_database.select(_database.banners)
              ..where((table) => table.isActive.equals(true))
              ..orderBy([(table) => OrderingTerm.asc(table.sortOrder)]))
            .get();

    final List<db.Section> sections =
        await (_database.select(_database.sections)
              ..where((table) => table.isActive.equals(true))
              ..orderBy([(table) => OrderingTerm.asc(table.sortOrder)]))
            .get();

    final List<db.Shop> shops =
        await (_database.select(_database.shops)
              ..where((table) => table.isActive.equals(true))
              ..orderBy([(table) => OrderingTerm.asc(table.sortOrder)]))
            .get();

    return HomeData(
      member: member,
      products: products,
      banners: banners,
      sections: sections,
      shops: shops,
    );
  }
}
