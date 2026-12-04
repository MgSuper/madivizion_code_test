import 'package:flutter/material.dart';

class HomeOfflineBanner extends StatelessWidget {
  const HomeOfflineBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
      color: const Color(0xFFFFE3B3),
      child: const Row(
        children: [
          Icon(Icons.wifi_off, size: 17, color: Color(0xFF805000)),
          SizedBox(width: 8),
          Text(
            'You are offline. Showing saved data.',
            style: TextStyle(
              color: Color(0xFF805000),
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
