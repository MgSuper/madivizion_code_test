import 'package:flutter/material.dart';
import 'package:jdonuts/core/extensions/l10n.dart';

class ProductDescription extends StatelessWidget {
  const ProductDescription({super.key, required this.description});

  final String description;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 95,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(Icons.help, color: Color(0xFF8BC34A), size: 22),
              const SizedBox(height: 5),
              Text(
                context.l10n.whatsThis,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF303030),
                ),
              ),
            ],
          ),
        ),
        Container(width: 1, height: 110, color: Colors.white),
        const SizedBox(width: 16),
        Expanded(
          child: Text(
            description,
            style: const TextStyle(
              color: Color(0xFF777777),
              fontSize: 15,
              height: 1.6,
            ),
          ),
        ),
      ],
    );
  }
}
