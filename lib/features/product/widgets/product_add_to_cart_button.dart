import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:jdonuts/core/extensions/l10n.dart';

class ProductAddToCartButton extends StatelessWidget {
  const ProductAddToCartButton({
    super.key,
    required this.totalPrice,
    required this.onPressed,
  });

  final num totalPrice;
  final VoidCallback onPressed;

  String _formatPrice(num price) {
    return NumberFormat('#,##0').format(price);
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      minimum: const EdgeInsets.fromLTRB(20, 12, 20, 16),
      child: SizedBox(
        height: 64,
        child: ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF55C9E5),
            foregroundColor: Colors.white,
            elevation: 0,
            shape: const StadiumBorder(),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                context.l10n.addToCart,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.2,
                ),
              ),
              const SizedBox(width: 14),
              Container(width: 1, height: 28, color: Colors.white70),
              const SizedBox(width: 14),
              Flexible(
                child: Text(
                  '${_formatPrice(totalPrice)} MMK',
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
