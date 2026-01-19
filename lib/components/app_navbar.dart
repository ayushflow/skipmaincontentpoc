import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AppNavBar extends StatelessWidget {
  const AppNavBar({super.key, required this.currentLocation});

  final String currentLocation;

  @override
  Widget build(BuildContext context) {
    final items = [
      _NavItem(label: 'Home', path: '/'),
      _NavItem(label: 'Verify Return', path: '/verify'),
      _NavItem(label: 'Payments', path: '/payments'),
      _NavItem(label: 'Support', path: '/support'),
    ];

    return DecoratedBox(
      decoration: const BoxDecoration(color: Color(0xFF223A8F)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: items.map((item) {
              final isActive = _isActive(item.path);
              return _NavButton(
                label: item.label,
                isActive: isActive,
                onTap: () => context.go(item.path),
              );
            }).toList(),
          ),
        ),
      ),
    );
  }

  bool _isActive(String path) {
    if (path == '/') {
      return currentLocation == '/';
    }
    return currentLocation.startsWith(path);
  }
}

class _NavItem {
  const _NavItem({required this.label, required this.path});

  final String label;
  final String path;
}

class _NavButton extends StatelessWidget {
  const _NavButton({
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  final String label;
  final bool isActive;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: isActive ? Colors.white : Colors.transparent,
              width: 3,
            ),
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isActive ? Colors.white : Colors.white70,
            fontWeight: isActive ? FontWeight.w600 : FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
