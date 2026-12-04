import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../providers/supabase_provider.dart';
import '../../features/auth/presentation/login_screen.dart';
import '../../features/dashboard/presentation/dashboard_screen.dart';
import '../../features/dashboard/presentation/dashboard_shell.dart';
import '../../features/leads/presentation/leads_list_screen.dart';
import '../../features/leads/presentation/lead_details_screen.dart';
import '../../features/leads/presentation/create_lead_screen.dart';
import '../../features/leads/presentation/edit_lead_screen.dart';
import '../../features/leads/presentation/import_editor_screen.dart';
import '../../models/lead.dart';
import '../../features/leads/data/csv_import_service.dart';

import '../../features/follow_ups/presentation/follow_ups_screen.dart';
import '../../features/onboarding/presentation/splash_screen.dart';
import '../../features/settings/presentation/about_app_screen.dart';
import '../../features/profile/presentation/profile_screen.dart';

final routerProvider = Provider<GoRouter>((ref) {
  final authState = ref.watch(authStateProvider);
  
  return GoRouter(
    initialLocation: '/splash',
    redirect: (context, state) {
      final isAuthenticated = authState.value?.session != null;
      final isGoingToAuth = state.matchedLocation == '/login' || state.matchedLocation == '/splash';
      
      if (!isAuthenticated && !isGoingToAuth) {
        return '/splash';
      }
      if (isAuthenticated && isGoingToAuth) {
        return '/';
      }
      
      // Removed role-based route guards as this app is now only for lead executives
      
      return null;
    },
    routes: [
      ShellRoute(
        builder: (context, state, child) {
          return DashboardShell(child: child);
        },
        routes: [
          GoRoute(
            path: '/',
            builder: (context, state) => const DashboardScreen(),
          ),
          GoRoute(
            path: '/leads',
            builder: (context, state) => const LeadsListScreen(),
            routes: [
              GoRoute(
                path: 'details',
                builder: (context, state) {
                  final lead = state.extra as Lead;
                  return LeadDetailsScreen(lead: lead);
                },
              ),
              GoRoute(
                path: 'create',
                builder: (context, state) => const CreateLeadScreen(),
              ),
              GoRoute(
                path: 'edit',
                builder: (context, state) {
                  final lead = state.extra as Lead;
                  return EditLeadScreen(lead: lead);
                },
              ),
              GoRoute(
                path: 'import',
                builder: (context, state) {
                  final data = state.extra as CsvImportData;
                  return LeadImportEditorScreen(importData: data);
                },
              ),
            ],
          ),
          GoRoute(
            path: '/follow-ups',
            builder: (context, state) => const FollowUpsScreen(),
          ),
        ],
      ),
      GoRoute(
        path: '/splash',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/about',
        builder: (context, state) => const AboutAppScreen(),
      ),
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/profile',
        builder: (context, state) => const ProfileScreen(),
      ),
    ],
  );
});

