import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../providers/user_profile_provider.dart';
import '../../../core/widgets/skeleton.dart';
import 'executive_dashboard_screen.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userProfileAsync = ref.watch(userProfileProvider);

    return Scaffold(
      body: SafeArea(
        child: userProfileAsync.when(
          loading: () => Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Skeleton(width: 200, height: 32), // Title
                SizedBox(height: 24),
                DashboardMetricsSkeleton(maxColumns: 3),
                SizedBox(height: 32),
                Skeleton(width: 150, height: 24), // Subtitle
                SizedBox(height: 16),
                Expanded(child: ListSkeleton(itemCount: 4)),
              ],
            ),
          ),
          error: (err, stack) => Center(child: Text('Error loading profile: $err')),
          data: (profile) {
            if (profile == null) {
              return const Center(child: Text('Profile not found.'));
            }

            return const ExecutiveDashboardScreen();
          },
        ),
      ),
    );
  }
}
