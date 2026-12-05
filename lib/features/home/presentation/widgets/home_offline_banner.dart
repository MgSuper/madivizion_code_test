import 'package:flutter/material.dart';
import 'package:jdonuts/core/extensions/l10n.dart';

class HomeOfflineBanner extends StatelessWidget {
  const HomeOfflineBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
      color: const Color(0xFFFFE3B3),
      child: Row(
        children: [
          const Icon(Icons.wifi_off, size: 17, color: Color(0xFF805000)),
          const SizedBox(width: 8),
          Text(
            context.l10n.offlineMessage,
            style: const TextStyle(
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
