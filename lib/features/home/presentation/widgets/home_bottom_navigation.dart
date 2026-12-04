import 'package:flutter/material.dart';

class HomeBottomNavigation extends StatelessWidget {
  const HomeBottomNavigation({
    super.key,
    required this.selectedIndex,
    required this.onItemSelected,
  });

  final int selectedIndex;
  final ValueChanged<int> onItemSelected;

  static const Color _backgroundColor = Color(0xFF55CBE0);
  static const Color _activeColor = Color(0xFFE94F9B);

  static const List<IconData> _icons = [
    Icons.home_outlined,
    Icons.workspace_premium_outlined,
    Icons.account_circle_outlined,
    Icons.account_balance_wallet_outlined,
    Icons.settings_outlined,
  ];

  static const List<String> _labels = [
    'Home',
    'Rewards',
    'Profile',
    'Wallet',
    'Settings',
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.transparent,
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
      child: SafeArea(
        top: false,
        child: Container(
          height: 92,
          padding: const EdgeInsets.symmetric(horizontal: 10),
          decoration: BoxDecoration(
            color: _backgroundColor,
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(32),
              bottom: Radius.circular(12),
            ),
            border: Border.all(color: Colors.white, width: 1.5),
          ),
          child: Row(
            children: List.generate(_icons.length, (index) {
              final isSelected = selectedIndex == index;

              return Expanded(
                flex: isSelected ? 2 : 1,
                child: Center(
                  child: InkWell(
                    onTap: () => onItemSelected(index),
                    borderRadius: BorderRadius.circular(30),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      height: 48,
                      padding: EdgeInsets.symmetric(
                        horizontal: isSelected ? 12 : 8,
                      ),
                      decoration: BoxDecoration(
                        color: isSelected ? _activeColor : Colors.transparent,
                        borderRadius: BorderRadius.circular(30),
                        border: isSelected
                            ? Border.all(color: Colors.white, width: 1.5)
                            : null,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(_icons[index], size: 21, color: Colors.white),
                          if (isSelected) ...[
                            const SizedBox(width: 5),
                            Text(
                              _labels[index],
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}
