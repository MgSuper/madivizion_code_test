import 'package:flutter/material.dart';
import 'package:jdonuts/core/database/app_database.dart' as db;
import 'package:jdonuts/core/extensions/l10n.dart';
import 'package:jdonuts/features/home/presentation/widgets/home_shop_card.dart';

class HomeShopSection extends StatelessWidget {
  const HomeShopSection({super.key, required this.shops});

  final List<db.Shop> shops;

  @override
  Widget build(BuildContext context) {
    if (shops.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 14),
          child: Text(
            context.l10n.nearbyShops,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF252525),
            ),
          ),
        ),
        SizedBox(
          height: 230,
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            scrollDirection: Axis.horizontal,
            itemCount: shops.length,
            separatorBuilder: (_, _) => const SizedBox(width: 14),
            itemBuilder: (context, index) {
              return HomeShopCard(shop: shops[index]);
            },
          ),
        ),
        const SizedBox(height: 20),
      ],
    );
  }
}
