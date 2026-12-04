import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../models/team.dart';
import '../../../models/user_profile.dart';
import '../../../repositories/team_repository.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/widgets/skeleton.dart';
import '../../../core/theme/app_colors.dart';

final teamMembersProvider = FutureProvider.family<List<UserProfile>, String>((ref, teamId) async {
  final repo = ref.watch(teamRepositoryProvider);
  return repo.getTeamMembers(teamId);
});

class TeamDetailsScreen extends ConsumerWidget {
  final Team team;

  const TeamDetailsScreen({super.key, required this.team});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final membersAsync = ref.watch(teamMembersProvider(team.id));

    return Scaffold(
      appBar: AppBar(
        title: Text(team.name),
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          ref.invalidate(teamMembersProvider(team.id));
        },
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (team.description != null && team.description!.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(bottom: 24.0),
                  child: Text(
                    team.description!,
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: AppColors.textSecondaryLight,
                    ),
                  ),
                ),
              
              const SizedBox(height: 16),
              
              Text('Team Members', style: theme.textTheme.titleLarge),
              const SizedBox(height: 16),
              
              AppCard(
                child: membersAsync.when(
                  data: (members) {
                    if (members.isEmpty) {
                      return const Padding(
                        padding: EdgeInsets.all(16.0),
                        child: Text('No members in this team yet.'),
                      );
                    }
                    return ListView.separated(
                      padding: EdgeInsets.zero,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: members.length,
                      separatorBuilder: (context, index) => const Divider(height: 1),
                      itemBuilder: (context, index) {
                        final member = members[index];
                        final isManager = member.id == team.managerId;
                        final initial = (member.fullName != null && member.fullName!.isNotEmpty)
                            ? member.fullName![0].toUpperCase()
                            : '?';

                        return ListTile(
                          leading: CircleAvatar(
                            backgroundColor: theme.colorScheme.primaryContainer,
                            child: Text(
                              initial,
                              style: TextStyle(color: theme.colorScheme.onPrimaryContainer),
                            ),
                          ),
                          title: Text(member.fullName ?? 'Unknown', style: TextStyle(fontWeight: isManager ? FontWeight.bold : FontWeight.normal)),
                          subtitle: Text(member.email ?? 'No email'),
                          trailing: isManager
                            ? Container(
                                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                                decoration: BoxDecoration(
                                  color: theme.colorScheme.primary.withValues(alpha: 0.1),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Text(
                                  'Manager',
                                  style: TextStyle(
                                    color: theme.colorScheme.primary,
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              )
                            : null,
                        );
                      },
                    );
                  },
                  loading: () => const ListSkeleton(itemCount: 3),
                  error: (err, stack) => Text('Error: $err'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
