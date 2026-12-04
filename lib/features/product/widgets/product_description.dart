import 'package:flutter/material.dart';

class ProductDescription extends StatelessWidget {
  const ProductDescription({super.key, required this.description});

  final String description;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(
          width: 95,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.help, color: Color(0xFF8BC34A), size: 22),
              SizedBox(height: 5),
              Text(
                "What's this?",
                style: TextStyle(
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
