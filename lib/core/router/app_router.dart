import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/auth/presentation/providers/auth_provider.dart';
import '../../features/dashboard/presentation/screens/dashboard_screen.dart';
import '../../features/students/presentation/screens/students_screen.dart';
import '../../features/students/presentation/screens/student_form_screen.dart';
import '../../features/students/presentation/screens/student_detail_screen.dart';
import '../../features/psychological/presentation/screens/psych_screen.dart';
import '../../features/psychological/presentation/screens/psych_form_screen.dart';
import '../../features/counseling/presentation/screens/counseling_screen.dart';
import '../../features/counseling/presentation/screens/counseling_form_screen.dart';
import '../../features/backup/presentation/screens/backup_screen.dart';
import '../../features/users/presentation/screens/users_screen.dart';
import '../../features/settings/presentation/screens/settings_screen.dart';
import '../../features/archive/presentation/screens/archive_screen.dart';
import '../../features/monitoring/presentation/screens/monitoring_screen.dart';
import '../widgets/app_shell.dart';

final _rootKey = GlobalKey<NavigatorState>();
final _shellKey = GlobalKey<NavigatorState>();

class _AuthChangeNotifier extends ChangeNotifier {
  _AuthChangeNotifier(Ref ref) {
    ref.listen(authProvider, (_, __) => notifyListeners());
  }
}

final routerProvider = Provider<GoRouter>((ref) {
  final notifier = _AuthChangeNotifier(ref);
  ref.onDispose(notifier.dispose);

  return GoRouter(
    navigatorKey: _rootKey,
    initialLocation: '/dashboard',
    refreshListenable: notifier,
    redirect: (context, state) {
      final isLoggedIn = ref.read(authProvider).isAuthenticated;
      final isLoginRoute = state.matchedLocation == '/login';

      if (!isLoggedIn && !isLoginRoute) return '/login';
      if (isLoggedIn && isLoginRoute) return '/dashboard';
      return null;
    },
    routes: [
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      ShellRoute(
        navigatorKey: _shellKey,
        builder: (context, state, child) => AppShell(child: child),
        routes: [
          GoRoute(
            path: '/dashboard',
            builder: (context, state) => const DashboardScreen(),
          ),
          GoRoute(
            path: '/students',
            builder: (context, state) => const StudentsScreen(),
            routes: [
              GoRoute(
                path: 'new',
                builder: (context, state) => const StudentFormScreen(),
              ),
              GoRoute(
                path: ':id',
                builder: (context, state) =>
                    StudentDetailScreen(id: state.pathParameters['id']!),
                routes: [
                  GoRoute(
                    path: 'edit',
                    builder: (context, state) => StudentFormScreen(
                        studentId: state.pathParameters['id']!),
                  ),
                ],
              ),
            ],
          ),
          GoRoute(
            path: '/psychological',
            builder: (context, state) => const PsychScreen(),
            routes: [
              GoRoute(
                path: 'new',
                builder: (context, state) => PsychFormScreen(
                  studentId: state.uri.queryParameters['studentId'],
                ),
              ),
              GoRoute(
                path: ':id/edit',
                builder: (context, state) => PsychFormScreen(
                  testId: state.pathParameters['id'],
                ),
              ),
            ],
          ),
          GoRoute(
            path: '/counseling',
            builder: (context, state) => const CounselingScreen(),
            routes: [
              GoRoute(
                path: 'new',
                builder: (context, state) => CounselingFormScreen(
                  studentId: state.uri.queryParameters['studentId'],
                ),
              ),
              GoRoute(
                path: ':id/edit',
                builder: (context, state) => CounselingFormScreen(
                  sessionId: state.pathParameters['id'],
                ),
              ),
            ],
          ),
          GoRoute(
            path: '/backup',
            builder: (context, state) => const BackupScreen(),
          ),
          GoRoute(
            path: '/users',
            builder: (context, state) => const UsersScreen(),
          ),
          GoRoute(
            path: '/settings',
            builder: (context, state) => const SettingsScreen(),
          ),
          GoRoute(
            path: '/archive',
            builder: (context, state) => const ArchiveScreen(),
          ),
          GoRoute(
            path: '/monitoring',
            builder: (context, state) => const MonitoringScreen(),
          ),
        ],
      ),
    ],
  );
});
