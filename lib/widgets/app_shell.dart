import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../app_theme.dart';
import '../core/providers/app_providers.dart';
import '../screens/bookings_page.dart';
import '../screens/clinics_page.dart';
import '../screens/home_page.dart';
import '../screens/profile_page.dart';

class AppShell extends ConsumerWidget {
  const AppShell({super.key});

  static const List<_NavItem> _items = [
    _NavItem('Home', FontAwesomeIcons.house),
    _NavItem('Clinics', FontAwesomeIcons.squarePlus),
    _NavItem('Bookings', FontAwesomeIcons.calendarDay),
    _NavItem('Profile', FontAwesomeIcons.user),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentIndex = ref.watch(bottomNavProvider);
    final pages = [
      const HomePage(),
      const ClinicsPage(),
      const BookingsPage(),
      const ProfilePage(),
    ];

    return Scaffold(
      body: SafeArea(child: pages[currentIndex]),
      bottomNavigationBar: Container(
        padding: EdgeInsets.only(bottom: MediaQuery.paddingOf(context).bottom),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
          boxShadow: [
            BoxShadow(
              color: AppTheme.slate900.withValues(alpha: 0.08),
              blurRadius: 30,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(_items.length, (index) {
              final item = _items[index];
              final isActive = index == currentIndex;

              return Expanded(
                child: GestureDetector(
                  key: ValueKey('nav_item_$index'),
                  onTap: () =>
                      ref.read(bottomNavProvider.notifier).setIndex(index),
                  behavior: HitTestBehavior.opaque,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color: isActive
                              ? AppTheme.primary50
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: FaIcon(
                          item.icon,
                          size: 18,
                          color: isActive
                              ? AppTheme.primaryDefault
                              : AppTheme.slate400,
                        ),
                      ),
                      const SizedBox(height: 6),
                      DefaultTextStyle(
                        style: TextStyle(
                          fontSize: 11,
                          fontFamily: 'Manrope',
                          fontWeight: isActive
                              ? FontWeight.w800
                              : FontWeight.w600,
                          color: isActive
                              ? AppTheme.primaryDefault
                              : AppTheme.slate400,
                        ),
                        child: Text(item.label),
                      ),
                    ],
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

class _NavItem {
  const _NavItem(this.label, this.icon);

  final String label;
  final IconData icon;
}
