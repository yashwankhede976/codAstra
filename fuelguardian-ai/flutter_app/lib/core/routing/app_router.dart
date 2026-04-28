import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/alerts/alerts_center_screen.dart';
import '../../features/analytics/analytics_screen.dart';
import '../../features/auth/login_screen.dart';
import '../../features/dashboard/dashboard_screen.dart';
import '../../features/live_map/live_map_screen.dart';
import '../../features/settings/settings_screen.dart';
import '../../features/simulation_lab/simulation_lab_screen.dart';
import '../../features/tankers/tanker_details_screen.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/dashboard',
    routes: [
      GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),
      GoRoute(path: '/dashboard', builder: (context, state) => const DashboardScreen()),
      GoRoute(path: '/map', builder: (context, state) => const LiveMapScreen()),
      GoRoute(path: '/tankers', builder: (context, state) => const TankerDetailsScreen()),
      GoRoute(path: '/alerts', builder: (context, state) => const AlertsCenterScreen()),
      GoRoute(path: '/simulation', builder: (context, state) => const SimulationLabScreen()),
      GoRoute(path: '/analytics', builder: (context, state) => const AnalyticsScreen()),
      GoRoute(path: '/settings', builder: (context, state) => const SettingsScreen()),
    ],
  );
});
