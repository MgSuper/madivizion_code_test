import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:jdonuts/core/database/app_database.dart' as db;
import 'package:jdonuts/features/product/widgets/product_add_to_cart_button.dart';
import 'package:jdonuts/features/product/widgets/product_description.dart';
import 'package:jdonuts/features/product/widgets/product_detail_card.dart';

class ProductDetailScreen extends StatefulWidget {
  const ProductDetailScreen({super.key, required this.product});

  final db.Product product;

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  int _quantity = 1;

  String _formatPrice(num price) {
    return NumberFormat('#,##0').format(price);
  }

  void _decreaseQuantity() {
    if (_quantity > 1) {
      setState(() => _quantity--);
    }
  }

  void _increaseQuantity() {
    setState(() => _quantity++);
  }

  void _addToCart() {
    final total = widget.product.price * _quantity;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '${widget.product.name} added • ${_formatPrice(total)} MMK',
        ),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final product = widget.product;
    final totalPrice = product.price * _quantity;

    return Scaffold(
      backgroundColor: const Color(0xFFEEF0F1),
      appBar: AppBar(
        backgroundColor: const Color(0xFFEEF0F1),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF252525)),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ProductDetailCard(
              product: product,
              quantity: _quantity,
              onIncrease: _increaseQuantity,
              onDecrease: _decreaseQuantity,
            ),
            const SizedBox(height: 55),
            ProductDescription(description: product.description),
          ],
        ),
      ),
      bottomNavigationBar: ProductAddToCartButton(
        totalPrice: totalPrice,
        onPressed: _addToCart,
      ),
    );
  }
}
