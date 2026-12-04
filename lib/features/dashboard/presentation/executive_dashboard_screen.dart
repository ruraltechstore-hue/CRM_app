import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:go_router/go_router.dart';
import '../../../core/widgets/app_kpi_card.dart';
import '../../../repositories/lead_repository.dart';
import '../../../repositories/team_repository.dart';
import '../../../repositories/follow_up_repository.dart';
import '../../../models/lead.dart';
import '../../../models/team.dart';
import '../../../core/widgets/status_badge.dart';
import '../../../core/widgets/skeleton.dart';
import 'package:lottie/lottie.dart';

final execMetricsProvider = FutureProvider<Map<String, dynamic>>((ref) {
  return ref.watch(leadRepositoryProvider).getDashboardMetrics();
});

final execFollowUpsCountProvider = FutureProvider<int>((ref) async {
  final followUps = await ref
      .watch(followUpRepositoryProvider)
      .getMyFollowUps();
  return followUps
      .where((f) => f.status.toString().split('.').last == 'pending')
      .length;
});

final execNewLeadsCountProvider = FutureProvider<int>((ref) async {
  final leads = await ref
      .watch(leadRepositoryProvider)
      .getRecentLeads(limit: 100);
  return leads.where((l) => l.status == LeadStatus.newLead).length;
});

final execRecentLeadsProvider = FutureProvider<List<Lead>>((ref) {
  return ref.watch(leadRepositoryProvider).getRecentLeads(limit: 5);
});

final myTeamsProvider = FutureProvider<List<Team>>((ref) {
  return ref.watch(teamRepositoryProvider).getMyTeams();
});

class ExecutiveDashboardScreen extends ConsumerWidget {
  const ExecutiveDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final metricsAsync = ref.watch(execMetricsProvider);
    final leadsAsync = ref.watch(execRecentLeadsProvider);
    final teamsAsync = ref.watch(myTeamsProvider);
    final followUpsCountAsync = ref.watch(execFollowUpsCountProvider);

    return RefreshIndicator(
      onRefresh: () async {
        ref.invalidate(execMetricsProvider);
        ref.invalidate(execRecentLeadsProvider);
        ref.invalidate(myTeamsProvider);
        ref.invalidate(execFollowUpsCountProvider);
      },
      child: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(
            left: 24.0,
            right: 24.0,
            top: 24.0,
            bottom: 120.0,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'My Pipeline',
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 24),
              metricsAsync.when(
                loading: () => const DashboardMetricsSkeleton(),
                error: (e, st) => Text('Error loading metrics: $e'),
                data: (metrics) => LayoutBuilder(
                  builder: (context, constraints) {
                    int crossAxisCount = constraints.maxWidth > 600 ? 3 : 2;
                    double itemWidth =
                        (constraints.maxWidth - (crossAxisCount - 1) * 16) /
                        crossAxisCount;
                    double childAspectRatio =
                        itemWidth / 150; // Fixed height of 150

                    return GridView.count(
                      crossAxisCount: crossAxisCount,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      childAspectRatio: childAspectRatio,
                      children: [
                        AppKpiCard(
                          title: 'My Total Leads',
                          value: metrics['total_leads'].toString(),
                          icon: LucideIcons.contact,
                          isDark: true,
                          onTap: () => context.go('/leads'),
                        ),
                        AppKpiCard(
                          title: 'New Leads',
                          value:
                              ref
                                  .watch(execNewLeadsCountProvider)
                                  .value
                                  ?.toString() ??
                              '0',
                          icon: LucideIcons.sparkles,
                          onTap: () => context.go('/leads'),
                        ),
                        AppKpiCard(
                          title: 'Pending Follow Ups',
                          value: followUpsCountAsync.value?.toString() ?? '0',
                          icon: LucideIcons.calendarClock,
                          onTap: () => context.go('/follow-ups'),
                        ),
                        AppKpiCard(
                          title: 'My Conversion',
                          value:
                              '${(metrics['conversion_rate'] as double).toStringAsFixed(1)}%',
                          icon: LucideIcons.target,
                          trend: 5.0,
                        ),
                      ],
                    );
                  },
                ),
              ),
              const SizedBox(height: 32),

              Text('My Teams', style: theme.textTheme.titleLarge),
              const SizedBox(height: 16),
              teamsAsync.when(
                loading: () => const ListSkeleton(itemCount: 2),
                error: (e, st) => Text('Error loading teams: $e'),
                data: (teams) {
                  if (teams.isEmpty) {
                    return const Padding(
                      padding: EdgeInsets.symmetric(vertical: 16.0),
                      child: Text('You are not assigned to any teams.'),
                    );
                  }
                  return ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: teams.length,
                    separatorBuilder: (context, index) => const Divider(),
                    itemBuilder: (context, index) {
                      final team = teams[index];
                      return ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: CircleAvatar(
                          backgroundColor: theme.colorScheme.tertiaryContainer,
                          child: Icon(
                            LucideIcons.users,
                            color: theme.colorScheme.onTertiaryContainer,
                          ),
                        ),
                        title: Text(team.name),
                        subtitle: Text(team.description ?? 'No description'),
                      );
                    },
                  );
                },
              ),

              const SizedBox(height: 32),
              Text('My Recent Leads', style: theme.textTheme.titleLarge),
              const SizedBox(height: 16),
              leadsAsync.when(
                loading: () => const ListSkeleton(itemCount: 5),
                error: (e, st) => Text('Error loading leads: $e'),
                data: (leads) {
                  if (leads.isEmpty) {
                    return Center(
                      child: Padding(
                        padding: const EdgeInsets.all(32.0),
                        child: Column(
                          children: [
                            Lottie.asset(
                              'assets/lotties/Empty Box.json',
                              width: MediaQuery.of(context).size.width * 0.7,
                              fit: BoxFit.fitWidth,
                            ),
                            const SizedBox(height: 16),
                            const Text('You have no leads assigned yet.'),
                          ],
                        ),
                      ),
                    );
                  }
                  return ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: leads.length,
                    separatorBuilder: (context, index) => const Divider(),
                    itemBuilder: (context, index) {
                      final lead = leads[index];
                      return ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: CircleAvatar(
                          backgroundColor: theme.colorScheme.primaryContainer,
                          child: Text(
                            lead.fullName.isNotEmpty
                                ? lead.fullName.substring(0, 1).toUpperCase()
                                : '?',
                            style: TextStyle(
                              color: theme.colorScheme.onPrimaryContainer,
                            ),
                          ),
                        ),
                        title: Text(lead.fullName),
                        subtitle: Text(lead.companyName ?? 'No Company'),
                        trailing: StatusBadge(status: lead.status),
                      );
                    },
                  );
                },
              ),
              const SizedBox(height: 98),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  '#CRM app',
                  style: theme.textTheme.displayLarge?.copyWith(
                    fontWeight: FontWeight.w400,
                    color: Colors.black.withValues(alpha: 0.3),
                    fontSize: 62,
                  ),
                ),
              ),
              Transform.translate(
                offset: const Offset(0, -90),
                child: SizedBox(
                  width: double.infinity,
                  child: Lottie.asset(
                    'assets/lotties/crm.json',
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
