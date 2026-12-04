import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:flutter/services.dart';
import 'package:jdonuts/core/database/app_database.dart';

class DatabaseSeeder {
  DatabaseSeeder(this._database);

  final AppDatabase _database;

  static const String _seedAssetPath = 'assets/data/seed_data.json';

  Future<void> seedIfEmpty() async {
    await _database.transaction(() async {
      // Products are our seed completion indicator.
      // final existingProducts = await _database.select(_database.products).get();

      // if (existingProducts.isNotEmpty) {
      //   return;
      // }

      final jsonString = await rootBundle.loadString(_seedAssetPath);
      final Map<String, dynamic> data = jsonDecode(jsonString);

      final productsEmpty =
          (await _database.select(_database.products).get()).isEmpty;

      final bannersEmpty =
          (await _database.select(_database.banners).get()).isEmpty;

      final sectionsEmpty =
          (await _database.select(_database.sections).get()).isEmpty;

      final shopsEmpty =
          (await _database.select(_database.shops).get()).isEmpty;

      final challengesEmpty =
          (await _database.select(_database.rewardsChallenges).get()).isEmpty;

      await _database.batch((batch) {
        if (productsEmpty) {
          final products = (data['products'] as List)
              .map(
                (item) => ProductsCompanion.insert(
                  id: item['id'] as String,
                  productCode: Value(item['productCode'] as String),
                  name: item['name'] as String,
                  description: item['description'] as String,
                  price: (item['price'] as num).toDouble(),
                  category: item['category'] as String,
                  imageAsset: item['imageAsset'] as String,
                  isAvailable: Value(item['isAvailable'] as bool),
                  isNew: Value(item['isNew'] as bool),
                  discountPercent: Value(item['discountPercent'] as int?),
                  sortOrder: Value(item['sortOrder'] as int),
                ),
              )
              .toList();

          batch.insertAll(_database.products, products);
        }

        if (bannersEmpty) {
          final banners = (data['banners'] as List)
              .map(
                (item) => BannersCompanion.insert(
                  id: item['id'] as String,
                  title: Value(item['title'] as String?),
                  subtitle: Value(item['subtitle'] as String?),
                  imageAsset: item['imageAsset'] as String,
                  sortOrder: Value(item['sortOrder'] as int),
                  isActive: Value(item['isActive'] as bool),
                ),
              )
              .toList();

          batch.insertAll(_database.banners, banners);
        }

        if (sectionsEmpty) {
          final sections = (data['sections'] as List)
              .map(
                (item) => SectionsCompanion.insert(
                  id: item['id'] as String,
                  title: item['title'] as String,
                  type: item['type'] as String,
                  sortOrder: Value(item['sortOrder'] as int),
                  isActive: Value(item['isActive'] as bool),
                ),
              )
              .toList();

          batch.insertAll(_database.sections, sections);
        }

        if (shopsEmpty) {
          final shops = (data['shops'] as List)
              .map(
                (item) => ShopsCompanion.insert(
                  id: item['id'] as String,
                  name: item['name'] as String,
                  address: item['address'] as String,
                  imageAsset: item['imageAsset'] as String,
                  sortOrder: Value(item['sortOrder'] as int),
                  isActive: Value(item['isActive'] as bool),
                ),
              )
              .toList();

          batch.insertAll(_database.shops, shops);
        }

        if (challengesEmpty) {
          final rewardsChallenges = (data['rewardsChallenges'] as List)
              .map(
                (item) => RewardsChallengesCompanion.insert(
                  id: item['id'] as String,
                  title: item['title'] as String,
                  description: Value(item['description'] as String?),
                  type: item['type'] as String,
                  currentProgress: Value(item['currentProgress'] as int),
                  targetProgress: item['targetProgress'] as int,
                  rewardPoints: item['rewardPoints'] as int,
                  imageAsset: item['imageAsset'] as String,
                  sortOrder: Value(item['sortOrder'] as int),
                ),
              )
              .toList();

          batch.insertAll(_database.rewardsChallenges, rewardsChallenges);
        }
      });
    });
  }
}
