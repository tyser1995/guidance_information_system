import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/presentation/providers/auth_provider.dart';
import '../../core/constants/app_constants.dart';
import '../../core/theme/app_theme.dart';

Color _roleColor(String role) {
  switch (role) {
    case 'super_admin':
      return AppTheme.danger;
    case 'counselor':
      return AppTheme.primary;
    default:
      return AppTheme.success;
  }
}

class AppShell extends ConsumerWidget {
  final Widget child;
  const AppShell({super.key, required this.child});

  static const _allDestinations = [
    _NavItem('/dashboard', Icons.dashboard_rounded, Icons.dashboard_outlined, 'Dashboard', false),
    _NavItem('/students', Icons.people_rounded, Icons.people_outline_rounded, 'Students', false),
    _NavItem('/psychological', Icons.psychology_rounded, Icons.psychology_outlined, 'Psych Tests', false),
    _NavItem('/counseling', Icons.forum_rounded, Icons.forum_outlined, 'Counseling', false),
    _NavItem('/monitoring', Icons.bar_chart_rounded, Icons.bar_chart_outlined, 'Monitoring', false),
    _NavItem('/archive', Icons.archive_rounded, Icons.archive_outlined, 'Archive', false),
    _NavItem('/users', Icons.manage_accounts_rounded, Icons.manage_accounts_outlined, 'Users', true),
    _NavItem('/backup', Icons.backup_rounded, Icons.backup_outlined, 'Backup', true),
    _NavItem('/settings', Icons.settings_rounded, Icons.settings_outlined, 'Settings', true),
  ];

  List<_NavItem> _visibleDestinations(bool isSuperAdmin) {
    if (isSuperAdmin) return _allDestinations.toList();
    return _allDestinations.where((d) => !d.adminOnly).toList();
  }

  int _selectedIndex(String location, List<_NavItem> destinations) {
    for (int i = destinations.length - 1; i >= 0; i--) {
      if (location.startsWith(destinations[i].path)) return i;
    }
    return 0;
  }

  String _titleFor(String location, List<_NavItem> destinations) {
    for (int i = destinations.length - 1; i >= 0; i--) {
      if (location.startsWith(destinations[i].path)) return destinations[i].label;
    }
    return 'GIS';
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final location = GoRouterState.of(context).uri.path;
    final isSuperAdmin = ref.watch(isSuperAdminProvider);
    final user = ref.watch(currentUserProvider);
    final destinations = _visibleDestinations(isSuperAdmin);
    final selectedIndex = _selectedIndex(location, destinations);
    final isWide = MediaQuery.sizeOf(context).width >= 768;

    void logout() {
      ref.read(authProvider.notifier).logout();
      context.go('/login');
    }

    if (isWide) {
      return Scaffold(
        body: Row(
          children: [
            _SideNav(
              destinations: destinations,
              selectedIndex: selectedIndex,
              username: user?.fullName ?? '',
              role: user?.role ?? '',
              onTap: (i) => context.go(destinations[i].path),
              onLogout: logout,
            ),
            const VerticalDivider(width: 1),
            Expanded(child: child),
          ],
        ),
      );
    }

    // Mobile: AppBar + bottom nav with first 4 destinations
    final bottomDestinations = destinations.take(4).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(_titleFor(location, destinations)),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout_rounded),
            tooltip: 'Logout',
            onPressed: logout,
          ),
        ],
      ),
      body: child,
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: AppTheme.border)),
        ),
        child: NavigationBar(
          selectedIndex: selectedIndex.clamp(0, bottomDestinations.length - 1),
          onDestinationSelected: (i) => context.go(bottomDestinations[i].path),
          destinations: bottomDestinations
              .map((d) => NavigationDestination(
                    icon: Icon(d.inactiveIcon),
                    selectedIcon: Icon(d.icon),
                    label: d.label,
                  ))
              .toList(),
        ),
      ),
    );
  }
}

class _NavItem {
  final String path;
  final IconData icon;
  final IconData inactiveIcon;
  final String label;
  final bool adminOnly;

  const _NavItem(
      this.path, this.icon, this.inactiveIcon, this.label, this.adminOnly);
}

class _SideNav extends StatelessWidget {
  final List<_NavItem> destinations;
  final int selectedIndex;
  final String username;
  final String role;
  final ValueChanged<int> onTap;
  final VoidCallback onLogout;

  const _SideNav({
    required this.destinations,
    required this.selectedIndex,
    required this.username,
    required this.role,
    required this.onTap,
    required this.onLogout,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 220,
      color: Colors.white,
      child: Column(
        children: [
          const SizedBox(height: 20),
          // ── Branding ────────��─────────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: AppTheme.primary,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(Icons.school, color: Colors.white, size: 20),
                ),
                const SizedBox(width: 10),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'GIS',
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 14,
                          color: AppTheme.textPrimary,
                        ),
                      ),
                      Text(
                        'Guidance Services',
                        style: TextStyle(
                          fontSize: 11,
                          color: AppTheme.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          const Divider(),
          const SizedBox(height: 4),
          // ── Navigation list ───────────────────────────────────────────────
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              itemCount: destinations.length,
              itemBuilder: (_, i) {
                final d = destinations[i];
                final selected = selectedIndex == i;
                return Container(
                  margin: const EdgeInsets.symmetric(vertical: 1),
                  decoration: BoxDecoration(
                    color: selected
                        ? AppTheme.primary.withValues(alpha: 0.1)
                        : null,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: ListTile(
                    dense: true,
                    leading: Icon(
                      selected ? d.icon : d.inactiveIcon,
                      color: selected
                          ? AppTheme.primary
                          : AppTheme.textSecondary,
                      size: 20,
                    ),
                    title: Text(
                      d.label,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight:
                            selected ? FontWeight.w600 : FontWeight.w400,
                        color: selected
                            ? AppTheme.primary
                            : AppTheme.textSecondary,
                      ),
                    ),
                    onTap: () => onTap(i),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8)),
                  ),
                );
              },
            ),
          ),
          const Divider(),
          // ── User profile + logout ───────────────────────���─────────────────
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 16),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 16,
                  backgroundColor: AppTheme.primary.withValues(alpha: 0.15),
                  child: Text(
                    username.isNotEmpty ? username[0].toUpperCase() : '?',
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.primary,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        username,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: AppTheme.textPrimary,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 5, vertical: 1),
                        decoration: BoxDecoration(
                          color: _roleColor(role).withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          RoleConstants.label(role),
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                            color: _roleColor(role),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.logout_rounded,
                      size: 18, color: AppTheme.textSecondary),
                  tooltip: 'Logout',
                  onPressed: onLogout,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
