import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:lottie/lottie.dart';
import 'package:timeago/timeago.dart' as timeago;
import '../../../models/follow_up.dart';
import '../../../models/lead.dart';
import '../../../repositories/follow_up_repository.dart';
import '../../../repositories/lead_repository.dart';
import '../../../providers/user_profile_provider.dart';
import '../../../core/widgets/skeleton.dart';
import '../../../repositories/auth_repository.dart';


final myFollowUpsProvider = FutureProvider<List<FollowUp>>((ref) {
  return ref.watch(followUpRepositoryProvider).getMyFollowUps();
});

class FollowUpsScreen extends ConsumerStatefulWidget {
  const FollowUpsScreen({super.key});

  @override
  ConsumerState<FollowUpsScreen> createState() => _FollowUpsScreenState();
}

class _FollowUpsScreenState extends ConsumerState<FollowUpsScreen> {
  FollowUpStatus? _selectedStatus = FollowUpStatus.pending;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final followUpsAsync = ref.watch(myFollowUpsProvider);

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Follow Ups', style: theme.textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold)),
                  PopupMenuButton<String>(
                    icon: const Icon(LucideIcons.moreVertical),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                    color: theme.cardColor,
                    elevation: 8,
                    offset: const Offset(0, 40),
                    onSelected: (value) async {
                      if (value == 'profile') {
                        context.push('/profile');
                      } else if (value == 'about') {
                        context.push('/about');
                      } else if (value == 'logout') {
                        showDialog(
                          context: context,
                          builder: (context) => AlertDialog(
                            title: const Text('Log Out'),
                            content: const Text('Are you sure you want to log out?'),
                            actions: [
                              TextButton(
                                child: const Text('Cancel'),
                                onPressed: () => Navigator.pop(context),
                              ),
                              FilledButton(
                                style: FilledButton.styleFrom(backgroundColor: Colors.red),
                                onPressed: () async {
                                  Navigator.pop(context);
                                  await ref.read(authRepositoryProvider).signOut();
                                  if (context.mounted) {
                                    context.go('/login');
                                  }
                                },
                                child: const Text('Log Out'),
                              ),
                            ],
                          ),
                        );
                      }
                    },
                    itemBuilder: (context) => [
                      const PopupMenuItem(
                        value: 'profile',
                        child: Row(
                          children: [
                            Icon(LucideIcons.user, size: 20),
                            SizedBox(width: 12),
                            Text('Profile'),
                          ],
                        ),
                      ),
                      const PopupMenuItem(
                        value: 'about',
                        child: Row(
                          children: [
                            Icon(LucideIcons.info, size: 20),
                            SizedBox(width: 12),
                            Text('About App'),
                          ],
                        ),
                      ),
                      const PopupMenuDivider(),
                      const PopupMenuItem(
                        value: 'logout',
                        child: Row(
                          children: [
                            Icon(LucideIcons.logOut, size: 20, color: Colors.red),
                            SizedBox(width: 12),
                            Text('Log Out', style: TextStyle(color: Colors.red)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 48,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      decoration: BoxDecoration(
                        color: theme.cardColor,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: theme.dividerColor.withValues(alpha: 0.2)),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.04),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(14),
                          onTap: () {
                            showModalBottomSheet(
                              context: context,
                              useRootNavigator: true,
                              backgroundColor: theme.scaffoldBackgroundColor,
                              shape: const RoundedRectangleBorder(
                                borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                              ),
                              builder: (context) {
                                final items = [
                                  const DropdownMenuItem(value: null, child: Text('All Statuses')),
                                  ...FollowUpStatus.values.map((status) => DropdownMenuItem(
                                    value: status,
                                    child: Text(status.name.toUpperCase()),
                                  )),
                                ];
                                return SizedBox(
                                  height: 300,
                                  child: Column(
                                    children: [
                                      const Padding(
                                        padding: EdgeInsets.all(16.0),
                                        child: Text('Select Status', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                                      ),
                                      const Divider(height: 1),
                                      Expanded(
                                        child: ListView.builder(
                                          itemCount: items.length,
                                          itemBuilder: (context, index) {
                                            final item = items[index];
                                            final isSelected = item.value == _selectedStatus;
                                            return ListTile(
                                              title: DefaultTextStyle(
                                                style: theme.textTheme.bodyLarge!,
                                                child: item.child,
                                              ),
                                              trailing: isSelected ? const Icon(LucideIcons.check, color: Colors.green) : null,
                                              onTap: () {
                                                setState(() => _selectedStatus = item.value);
                                                Navigator.pop(context);
                                              },
                                            );
                                          },
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              },
                            );
                          },
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 4.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Text(
                                    _selectedStatus == null ? 'All Statuses' : _selectedStatus!.name.toUpperCase(),
                                    style: theme.textTheme.bodyMedium!.copyWith(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                                Icon(LucideIcons.chevronDown, size: 18, color: theme.colorScheme.primary),
                              ],
                            ),
                          ),
                        ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: RefreshIndicator(
                onRefresh: () async {
                  ref.invalidate(myFollowUpsProvider);
                },
                child: followUpsAsync.when(
                  loading: () => const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 24.0),
                    child: ListSkeleton(itemCount: 5),
                  ),
                  error: (e, st) => Center(child: Text('Error loading follow-ups: $e')),
                  data: (followUps) {
                    final filteredFollowUps = followUps.where((fu) {
                      return _selectedStatus == null || fu.status == _selectedStatus;
                    }).toList();

                    if (filteredFollowUps.isEmpty) {
                      return Center(
                        child: Padding(
                          padding: const EdgeInsets.all(32.0),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Lottie.asset('assets/lotties/Empty Box.json', width: MediaQuery.of(context).size.width * 0.7, fit: BoxFit.fitWidth),
                              const SizedBox(height: 16),
                              const Text('No follow ups found.'),
                            ],
                          ),
                        ),
                      );
                    }

                    return ListView.separated(
                      padding: const EdgeInsets.only(left: 24, right: 24, top: 8, bottom: 120),
                      itemCount: filteredFollowUps.length,
                      separatorBuilder: (context, index) => const SizedBox(height: 16),
                      itemBuilder: (context, index) {
                        final fu = filteredFollowUps[index];
                        final isOverdue = fu.dueAt.isBefore(DateTime.now()) && fu.status == FollowUpStatus.pending;
                        return Container(
                          decoration: BoxDecoration(
                            color: theme.cardColor,
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.08),
                                blurRadius: 15,
                                offset: const Offset(0, 6),
                              ),
                            ],
                            border: Border.all(
                              color: isOverdue ? Colors.red.withValues(alpha: 0.5) : theme.dividerColor.withValues(alpha: 0.3),
                            ),
                          ),
                          child: InkWell(
                            borderRadius: BorderRadius.circular(20),
                            onTap: fu.lead != null ? () {
                              context.push('/leads/details', extra: Lead.fromJson(fu.lead!));
                            } : null,
                            child: Padding(
                              padding: const EdgeInsets.all(16.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [

                                    Expanded(
                                      child: Text(
                                        fu.title,
                                        style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
                                      ),
                                    ),
                                    if (_selectedStatus == null) _buildStatusBadge(fu.status, theme),
                                  ],
                                ),
                                if (fu.lead != null && fu.lead!['full_name'] != null) ...[
                                  const SizedBox(height: 4),
                                  Row(
                                    children: [
                                      Icon(LucideIcons.user, size: 14, color: theme.colorScheme.primary),
                                      const SizedBox(width: 4),
                                      Expanded(
                                        child: Text(
                                          fu.lead!['full_name'],
                                          style: TextStyle(
                                            color: theme.colorScheme.primary,
                                            fontWeight: FontWeight.w500,
                                            fontSize: 14,
                                          ),
                                        ),
                                      ),
                                      if (fu.lead!['phone'] != null && fu.lead!['phone'].toString().isNotEmpty)
                                        Container(
                                          width: 32,
                                          height: 32,
                                          decoration: BoxDecoration(
                                            color: theme.colorScheme.primary.withValues(alpha: 0.1),
                                            shape: BoxShape.circle,
                                          ),
                                          child: IconButton(
                                            padding: EdgeInsets.zero,
                                            icon: Icon(LucideIcons.phone, color: theme.colorScheme.primary, size: 16),
                                            onPressed: () => _makePhoneCall(fu.lead!['phone']),
                                          ),
                                        )
                                    ],
                                  ),
                                ],
                                const SizedBox(height: 12),
                                Row(
                                  children: [
                                    Icon(LucideIcons.clock, size: 14, color: theme.colorScheme.onSurfaceVariant),
                                    const SizedBox(width: 4),
                                    Text(
                                      timeago.format(fu.dueAt, allowFromNow: true),
                                      style: TextStyle(
                                        color: isOverdue ? Colors.red : theme.colorScheme.onSurfaceVariant,
                                        fontSize: 14,
                                        fontWeight: isOverdue ? FontWeight.bold : FontWeight.normal,
                                      ),
                                    ),
                                  ],
                                ),
                                if (fu.notes != null && fu.notes!.isNotEmpty) ...[
                                  const SizedBox(height: 8),
                                  Text(
                                    fu.notes!,
                                    style: TextStyle(color: theme.colorScheme.onSurfaceVariant, fontSize: 14),
                                  ),
                                ],
                                if (fu.status == FollowUpStatus.pending) ...[
                                  const SizedBox(height: 16),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      TextButton(
                                        onPressed: () => _updateStatus(context, ref, fu, FollowUpStatus.cancelled),
                                        child: const Text('Cancel', style: TextStyle(color: Colors.red)),
                                      ),
                                      const SizedBox(width: 8),
                                      ElevatedButton(
                                        onPressed: () => _updateStatus(context, ref, fu, FollowUpStatus.completed),
                                        child: const Text('Complete'),
                                      ),
                                    ],
                                  ),
                                ]
                              ],
                            ),
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
  


  Future<void> _makePhoneCall(String phoneNumber) async {
    final Uri launchUri = Uri(
      scheme: 'tel',
      path: phoneNumber,
    );
    try {
      await launchUrl(launchUri);
    } catch (e) {
      debugPrint('Could not launch $launchUri');
    }
  }

  Future<void> _updateStatus(BuildContext context, WidgetRef ref, FollowUp fu, FollowUpStatus status) async {
    if (status == FollowUpStatus.completed && fu.lead != null) {
      final parsedLead = Lead.fromJson(fu.lead!);
      
      final newLeadStatus = await showDialog<LeadStatus>(
        context: context,
        builder: (context) {
          LeadStatus? selectedStatus = parsedLead.status;
          return AlertDialog(
            title: const Text('Complete Follow-up'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('Would you like to update the lead status?'),
                const SizedBox(height: 16),
                DropdownButtonFormField<LeadStatus>(
                  value: selectedStatus,
                  decoration: const InputDecoration(
                    labelText: 'Lead Status',
                    border: OutlineInputBorder(),
                  ),
                  items: LeadStatus.values.map((s) => DropdownMenuItem(
                    value: s,
                    child: Text(s.name.toUpperCase()),
                  )).toList(),
                  onChanged: (val) {
                    selectedStatus = val;
                  },
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Cancel'),
              ),
              ElevatedButton(
                onPressed: () => Navigator.pop(context, selectedStatus),
                child: const Text('Complete & Update'),
              ),
            ],
          );
        },
      );

      if (newLeadStatus == null) return; // User cancelled

      try {
        final currentUser = await ref.read(userProfileProvider.future);
        if (currentUser != null && context.mounted) {
          await ref.read(leadRepositoryProvider).updateLeadStatus(
            fu.leadId,
            newLeadStatus,
            currentUser.id,
          );
        }
      } catch (e) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error updating lead status: $e')));
        }
      }
    }

    try {
      await ref.read(followUpRepositoryProvider).updateFollowUpStatus(fu.id, status);
      ref.invalidate(myFollowUpsProvider);
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Follow-up marked as ${status.name}')));
    } catch (e) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error: $e')));
    }
  }

  Widget _buildStatusBadge(FollowUpStatus status, ThemeData theme) {
    Color bgColor;
    Color textColor;

    switch (status) {
      case FollowUpStatus.pending:
        bgColor = Colors.orange.withValues(alpha: 0.2);
        textColor = Colors.orange.shade800;
        break;
      case FollowUpStatus.completed:
        bgColor = Colors.green.withValues(alpha: 0.2);
        textColor = Colors.green.shade800;
        break;
      case FollowUpStatus.cancelled:
        bgColor = Colors.grey.withValues(alpha: 0.2);
        textColor = Colors.grey.shade800;
        break;
      case FollowUpStatus.overdue:
        bgColor = Colors.red.withValues(alpha: 0.2);
        textColor = Colors.red.shade800;
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        status.name.toUpperCase(),
        style: TextStyle(
          color: textColor,
          fontSize: 10,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
