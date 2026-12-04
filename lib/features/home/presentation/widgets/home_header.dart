import 'package:flutter/material.dart';
import 'package:jdonuts/features/auth/domain/entities/member.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key, required this.member});

  final Member? member;

  @override
  Widget build(BuildContext context) {
    final name = member?.firstName ?? 'Guest';
    final tier = member?.tier ?? 'Bronze';
    final points = member?.points ?? 0;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      child: Row(
        children: [
          CircleAvatar(
            radius: 27,
            backgroundColor: Colors.grey.shade200,
            backgroundImage: const AssetImage(
              'assets/images/profile/default_avatar.jpeg',
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  '$tier member',
                  style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
                ),
                const SizedBox(height: 5),
                Text(
                  '$points points',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.all(11),
            decoration: BoxDecoration(
              color: const Color(0xFFFF8A24),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Stack(
              clipBehavior: Clip.none,
              children: [
                Icon(Icons.notifications_none, color: Colors.white, size: 25),
                Positioned(
                  right: -9,
                  top: -8,
                  child: CircleAvatar(
                    radius: 9,
                    backgroundColor: Colors.white,
                    child: Text(
                      '2',
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
