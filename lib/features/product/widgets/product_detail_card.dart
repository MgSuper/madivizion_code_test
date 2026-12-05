import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:jdonuts/core/database/app_database.dart' as db;
import 'package:jdonuts/core/extensions/l10n.dart';
import 'package:jdonuts/features/product/widgets/product_quantity_selector.dart';

class ProductDetailCard extends StatelessWidget {
  const ProductDetailCard({
    super.key,
    required this.product,
    required this.quantity,
    required this.onIncrease,
    required this.onDecrease,
  });

  final db.Product product;
  final int quantity;
  final VoidCallback onIncrease;
  final VoidCallback onDecrease;

  String _formatPrice(num price) {
    return NumberFormat('#,##0').format(price);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 510,
      padding: const EdgeInsets.fromLTRB(22, 22, 22, 0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  product.productCode,
                  style: const TextStyle(
                    color: Color(0xFF89939D),
                    fontSize: 14,
                  ),
                ),
              ),
              if (product.isNew)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFF8127),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    context.l10n.newBadge,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            product.name,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: Color(0xFF171717),
              fontSize: 27,
              fontWeight: FontWeight.bold,
              height: 1.1,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            '${_formatPrice(product.price)} MMK',
            style: const TextStyle(
              color: Color(0xFF252525),
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          Expanded(
            child: Hero(
              tag: 'product-${product.id}',
              child: Image.asset(
                product.imageAsset,
                width: double.infinity,
                fit: BoxFit.contain,
                errorBuilder: (_, _, _) => const Center(
                  child: Icon(
                    Icons.image_not_supported_outlined,
                    size: 60,
                    color: Colors.grey,
                  ),
                ),
              ),
            ),
          ),
          ProductQuantitySelector(
            quantity: quantity,
            onIncrease: onIncrease,
            onDecrease: onDecrease,
          ),
        ],
      ),
    );
  }
}
