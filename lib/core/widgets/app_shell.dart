import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/presentation/providers/auth_provider.dart';
import '../../core/constants/app_constants.dart';
import '../../core/theme/app_theme.dart';

class AppShell extends ConsumerWidget {
  final Widget child;
  const AppShell({super.key, required this.child});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(currentUserProvider);
    final isSuperAdmin = ref.watch(isSuperAdminProvider);
    final location = GoRouterState.of(context).matchedLocation;

    return Scaffold(
      body: Row(
        children: [
          NavigationRail(
            extended: true,
            minExtendedWidth: 220,
            backgroundColor: AppTheme.primaryColor,
            selectedIconTheme:
                const IconThemeData(color: Colors.white, size: 22),
            unselectedIconTheme:
                const IconThemeData(color: Colors.white60, size: 22),
            selectedLabelTextStyle:
                const TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
            unselectedLabelTextStyle: const TextStyle(color: Colors.white60),
            indicatorColor: Colors.white.withOpacity(0.15),
            leading: Padding(
              padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(Icons.school, color: Colors.white, size: 20),
                      ),
                      const SizedBox(width: 10),
                      const Expanded(
                        child: Text(
                          'GIS',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    user?.fullName ?? '',
                    style: const TextStyle(color: Colors.white70, fontSize: 12),
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    RoleConstants.label(user?.role ?? ''),
                    style: const TextStyle(color: Colors.white54, fontSize: 11),
                  ),
                ],
              ),
            ),
            trailing: Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: TextButton.icon(
                onPressed: () {
                  ref.read(authProvider.notifier).logout();
                  context.go('/login');
                },
                icon: const Icon(Icons.logout, color: Colors.white70, size: 18),
                label: const Text('Logout',
                    style: TextStyle(color: Colors.white70)),
              ),
            ),
            selectedIndex: _selectedIndex(location),
            onDestinationSelected: (idx) =>
                context.go(_destinations[idx].route),
            destinations: _destinations
                .where((d) => !d.adminOnly || isSuperAdmin)
                .map((d) => NavigationRailDestination(
                      icon: Icon(d.icon),
                      selectedIcon: Icon(d.selectedIcon),
                      label: Text(d.label),
                    ))
                .toList(),
          ),
          const VerticalDivider(thickness: 1, width: 1),
          Expanded(child: child),
        ],
      ),
    );
  }

  int _selectedIndex(String location) {
    for (var i = 0; i < _destinations.length; i++) {
      if (location.startsWith(_destinations[i].route)) return i;
    }
    return 0;
  }
}

class _NavDest {
  final String label;
  final IconData icon;
  final IconData selectedIcon;
  final String route;
  final bool adminOnly;

  const _NavDest({
    required this.label,
    required this.icon,
    required this.selectedIcon,
    required this.route,
    this.adminOnly = false,
  });
}

const _destinations = [
  _NavDest(
    label: 'Dashboard',
    icon: Icons.dashboard_outlined,
    selectedIcon: Icons.dashboard,
    route: '/dashboard',
  ),
  _NavDest(
    label: 'Students',
    icon: Icons.people_outlined,
    selectedIcon: Icons.people,
    route: '/students',
  ),
  _NavDest(
    label: 'Psych Tests',
    icon: Icons.psychology_outlined,
    selectedIcon: Icons.psychology,
    route: '/psychological',
  ),
  _NavDest(
    label: 'Counseling',
    icon: Icons.forum_outlined,
    selectedIcon: Icons.forum,
    route: '/counseling',
  ),
  _NavDest(
    label: 'Users',
    icon: Icons.manage_accounts_outlined,
    selectedIcon: Icons.manage_accounts,
    route: '/users',
    adminOnly: true,
  ),
  _NavDest(
    label: 'Backup & Restore',
    icon: Icons.backup_outlined,
    selectedIcon: Icons.backup,
    route: '/backup',
    adminOnly: true,
  ),
];
