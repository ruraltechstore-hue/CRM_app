import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:lottie/lottie.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import '../../../repositories/lead_repository.dart';
import '../../../repositories/team_repository.dart';
import '../../../models/lead.dart';
import '../../../models/team.dart';
import '../../../core/widgets/app_text_field.dart';
import '../../../core/widgets/status_badge.dart';
import '../../../core/widgets/skeleton.dart';

final leadsProvider = FutureProvider<List<Lead>>((ref) {
  return ref.watch(leadRepositoryProvider).getLeads();
});

final myTeamsFilterProvider = FutureProvider<List<Team>>((ref) {
  return ref.watch(teamRepositoryProvider).getMyTeams();
});

class LeadsListScreen extends ConsumerStatefulWidget {
  const LeadsListScreen({super.key});

  @override
  ConsumerState<LeadsListScreen> createState() => _LeadsListScreenState();
}

class _LeadsListScreenState extends ConsumerState<LeadsListScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  LeadStatus? _selectedStatus = LeadStatus.newLead;
  String? _selectedTeamId;

  @override
  void initState() {
    super.initState();
    _searchController.addListener(() {
      setState(() {
        _searchQuery = _searchController.text.toLowerCase();
      });
    });
  }
  
  Future<void> _makePhoneCall(String phoneNumber) async {
    final Uri launchUri = Uri(
      scheme: 'tel',
      path: phoneNumber,
    );
    if (await canLaunchUrl(launchUri)) {
      await launchUrl(launchUri);
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Could not launch dialer')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final leadsAsync = ref.watch(leadsProvider);
    final teamsAsync = ref.watch(myTeamsFilterProvider);
    final theme = Theme.of(context);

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
                  Text('Leads', style: theme.textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold)),
                  // Removed the plus icon for Lead Executive
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: AppTextField(
                label: '',
                hint: 'Search leads...',
                controller: _searchController,
                prefixIcon: const Icon(LucideIcons.search),
              ),
            ),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Row(
                children: [
                  Expanded(
                    child: _buildAppleDropdown<LeadStatus?>(
                      value: _selectedStatus,
                      hint: 'All Statuses',
                      items: [
                        const DropdownMenuItem(value: null, child: Text('All Statuses')),
                        ...LeadStatus.values.map((status) => DropdownMenuItem(
                          value: status,
                          child: Text(status.name.toUpperCase()),
                        )),
                      ],
                      onChanged: (value) => setState(() => _selectedStatus = value),
                      theme: theme,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: teamsAsync.when(
                      data: (teams) {
                        return _buildAppleDropdown<String?>(
                          value: _selectedTeamId,
                          hint: 'All Teams',
                          items: [
                            const DropdownMenuItem(value: null, child: Text('All Teams')),
                            ...teams.map((team) => DropdownMenuItem(
                              value: team.id,
                              child: Text(team.name, overflow: TextOverflow.ellipsis),
                            )),
                          ],
                          onChanged: (value) => setState(() => _selectedTeamId = value),
                          theme: theme,
                        );
                      },
                      loading: () => _buildAppleDropdown<String?>(
                        value: null,
                        hint: 'Loading...',
                        items: [],
                        onChanged: null,
                        theme: theme,
                      ),
                      error: (e, __) => _buildAppleDropdown<String?>(
                        value: null,
                        hint: 'All Teams',
                        items: [],
                        onChanged: null,
                        theme: theme,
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
                  ref.invalidate(leadsProvider);
                  ref.invalidate(myTeamsFilterProvider);
                },
                child: leadsAsync.when(
                  loading: () => const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 24.0),
                    child: ListSkeleton(itemCount: 8),
                  ),
                  error: (e, st) => Center(child: Text('Error loading leads: $e')),
                  data: (leads) {
                    final filteredLeads = leads.where((l) {
                      final matchesSearch = l.fullName.toLowerCase().contains(_searchQuery) ||
                          (l.companyName?.toLowerCase().contains(_searchQuery) ?? false) ||
                          (l.email?.toLowerCase().contains(_searchQuery) ?? false) ||
                          (l.phone?.contains(_searchQuery) ?? false);
                      final matchesStatus = _selectedStatus == null || l.status == _selectedStatus;
                      final matchesTeam = _selectedTeamId == null || l.teamId == _selectedTeamId;
                      return matchesSearch && matchesStatus && matchesTeam;
                    }).toList();

                    if (filteredLeads.isEmpty) {
                      return Center(
                        child: Padding(
                          padding: const EdgeInsets.all(32.0),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Lottie.asset('assets/lotties/Empty Box.json', width: MediaQuery.of(context).size.width * 0.7, fit: BoxFit.fitWidth),
                              const SizedBox(height: 16),
                              const Text('No leads found.'),
                            ],
                          ),
                        ),
                      );
                    }

                    return ListView.separated(
                      padding: const EdgeInsets.only(left: 24, right: 24, top: 8, bottom: 120),
                      itemCount: filteredLeads.length,
                      separatorBuilder: (context, index) => const SizedBox(height: 16),
                      itemBuilder: (context, index) {
                        final lead = filteredLeads[index];
                        return Slidable(
                          key: ValueKey(lead.id),
                            endActionPane: lead.phone != null && lead.phone!.isNotEmpty ? ActionPane(
                              motion: const ScrollMotion(),
                              dismissible: DismissiblePane(
                                onDismissed: () {},
                                confirmDismiss: () async {
                                  final Uri launchUri = Uri(scheme: 'tel', path: lead.phone!);
                                  try {
                                    await launchUrl(launchUri);
                                  } catch (e) {
                                    debugPrint('Could not launch $launchUri');
                                  }
                                  return false; // Don't actually dismiss the item
                                },
                              ),
                              children: [
                                SlidableAction(
                                  onPressed: (_) async {
                                    final Uri launchUri = Uri(scheme: 'tel', path: lead.phone!);
                                    try {
                                      await launchUrl(launchUri);
                                    } catch (e) {
                                      debugPrint('Could not launch $launchUri');
                                    }
                                  },
                                  backgroundColor: Colors.green,
                                  foregroundColor: Colors.white,
                                  icon: LucideIcons.phone,
                                  label: 'Call',
                                  borderRadius: BorderRadius.circular(20),
                                ),
                              ],
                            ) : null,
                          child: Container(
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
                              color: theme.dividerColor.withValues(alpha: 0.3),
                            ),
                          ),
                          child: InkWell(
                            borderRadius: BorderRadius.circular(20),
                            onTap: () {
                              context.push('/leads/details', extra: lead);
                            },
                            child: Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: Row(
                                children: [
                                  CircleAvatar(
                                    radius: 26,
                                    backgroundColor: theme.colorScheme.primaryContainer,
                                    child: Text(
                                      lead.fullName.isNotEmpty ? lead.fullName.substring(0, 1).toUpperCase() : '?',
                                      style: TextStyle(
                                        color: theme.colorScheme.onPrimaryContainer,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 22,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 16),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          lead.fullName,
                                          style: const TextStyle(
                                            fontWeight: FontWeight.w600,
                                            fontSize: 16,
                                          ),
                                        ),
                                        if (_selectedTeamId == null && teamsAsync.value != null && lead.teamId != null) ...[
                                          Builder(builder: (context) {
                                            final team = teamsAsync.value!.where((t) => t.id == lead.teamId).firstOrNull;
                                            if (team == null) return const SizedBox.shrink();
                                            return Padding(
                                              padding: const EdgeInsets.only(top: 2),
                                              child: Text(
                                                team.name,
                                                style: TextStyle(
                                                  color: theme.colorScheme.primary,
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              ),
                                            );
                                          }),
                                        ],
                                        const SizedBox(height: 4),
                                        Text(
                                          lead.phone?.isNotEmpty == true
                                              ? lead.phone!
                                              : (lead.email ?? lead.companyName ?? 'No contact info'),
                                          style: TextStyle(
                                            color: theme.colorScheme.onSurfaceVariant,
                                            fontSize: 14,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  if (_selectedStatus == null) ...[
                                    StatusBadge(status: lead.status),
                                    const SizedBox(width: 12),
                                  ],
                                  if (lead.phone != null && lead.phone!.isNotEmpty)
                                    Container(
                                      width: 40,
                                      height: 40,
                                      decoration: BoxDecoration(
                                        color: theme.colorScheme.primary.withValues(alpha: 0.1),
                                        shape: BoxShape.circle,
                                      ),
                                      child: IconButton(
                                        padding: EdgeInsets.zero,
                                        icon: Icon(LucideIcons.phone, color: theme.colorScheme.primary, size: 20),
                                        onPressed: () => _makePhoneCall(lead.phone!),
                                      ),
                                    )
                                  else
                                    const Icon(LucideIcons.chevronRight, color: Colors.grey, size: 24),
                                ],
                              ),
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

  Widget _buildAppleDropdown<T>({
    required T? value,
    required String hint,
    required List<DropdownMenuItem<T>> items,
    required ValueChanged<T?>? onChanged,
    required ThemeData theme,
  }) {
    return Container(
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
          if (onChanged == null) return;
          showModalBottomSheet(
            context: context,
            useRootNavigator: true,
            backgroundColor: theme.scaffoldBackgroundColor,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            ),
            builder: (context) {
              return SizedBox(
                height: 300,
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Text('Select $hint', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    ),
                    const Divider(height: 1),
                    Expanded(
                      child: ListView.builder(
                        itemCount: items.length,
                        itemBuilder: (context, index) {
                          final item = items[index];
                          final isSelected = item.value == value;
                          return ListTile(
                            title: DefaultTextStyle(
                              style: theme.textTheme.bodyLarge!,
                              child: item.child,
                            ),
                            trailing: isSelected ? const Icon(LucideIcons.check, color: Colors.green) : null,
                            onTap: () {
                              onChanged(item.value);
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
                child: Builder(
                  builder: (context) {
                    final selectedItem = items.where((item) => item.value == value).firstOrNull;
                    if (selectedItem != null) {
                      return DefaultTextStyle(
                        style: theme.textTheme.bodyMedium!.copyWith(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                        child: selectedItem.child,
                      );
                    }
                    return Text(hint, style: TextStyle(fontSize: 14, color: theme.colorScheme.onSurfaceVariant));
                  },
                ),
              ),
              Icon(LucideIcons.chevronDown, size: 18, color: theme.colorScheme.primary),
            ],
          ),
        ),
      ),
    );
  }
}
