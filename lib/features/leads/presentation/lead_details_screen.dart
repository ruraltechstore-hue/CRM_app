import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../models/lead.dart';
import '../../../repositories/lead_repository.dart';
import '../../../repositories/follow_up_repository.dart';
import '../../../providers/user_profile_provider.dart';
import 'leads_list_screen.dart';

class LeadDetailsScreen extends ConsumerStatefulWidget {
  final Lead lead;

  const LeadDetailsScreen({super.key, required this.lead});

  @override
  ConsumerState<LeadDetailsScreen> createState() => _LeadDetailsScreenState();
}

class _LeadDetailsScreenState extends ConsumerState<LeadDetailsScreen> {
  late Lead _currentLead;

  @override
  void initState() {
    super.initState();
    _currentLead = widget.lead;
  }

  void _showStatusUpdateSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.of(context).size.height * 0.7,
          ),
          child: ListView(
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(context).viewInsets.bottom + 24,
              left: 24.0, right: 24.0, top: 0.0,
            ),
            children: [
              Text('Update Status', style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 16),
              ...LeadStatus.values.map((status) {
                return ListTile(
                  title: Text(status.name.toUpperCase()),
                  trailing: _currentLead.status == status ? const Icon(LucideIcons.check, color: Colors.green) : null,
                  onTap: () async {
                    Navigator.pop(context);
                    await _updateStatus(status);
                  },
                );
              }),
            ],
          ),
        );
      },
    );
  }

  Future<void> _updateStatus(LeadStatus newStatus) async {
    if (newStatus == _currentLead.status) return;
    
    final currentUser = await ref.read(userProfileProvider.future);
    if (currentUser == null) return;

    if (!mounted) return;
    if (newStatus == LeadStatus.followUp) {
      final date = await showDatePicker(
        context: context,
        initialDate: DateTime.now().add(const Duration(days: 1)),
        firstDate: DateTime.now(),
        lastDate: DateTime.now().add(const Duration(days: 365)),
      );
      if (date == null) return;
      
      if (!mounted) return;
      final time = await showTimePicker(
        context: context,
        initialTime: TimeOfDay.now(),
      );
      if (time == null) return;

      final followUpDateTime = DateTime(
        date.year, date.month, date.day, time.hour, time.minute
      );
      
      try {
        await ref.read(followUpRepositoryProvider).createFollowUp(
          leadId: _currentLead.id,
          organizationId: _currentLead.organizationId ?? '',
          assignedTo: currentUser.id,
          title: 'Follow up with ${_currentLead.fullName}',
          dueAt: followUpDateTime,
        );
      } catch (e) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error scheduling follow-up: $e')));
        return;
      }
    }

    try {
      await ref.read(leadRepositoryProvider).updateLeadStatus(
        _currentLead.id,
        newStatus,
        currentUser.id,
      );
      
      setState(() {
        _currentLead = _currentLead.copyWith(status: newStatus);
      });
      
      ref.invalidate(leadsProvider);
      
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text(newStatus == LeadStatus.followUp 
            ? 'Follow-up scheduled and status updated' 
            : 'Status updated')
      ));
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error updating status: $e')));
    }
  }

  Future<void> _editNotes() async {
    final controller = TextEditingController(text: _currentLead.notes);
    final newNotes = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Edit Notes'),
        content: TextField(
          controller: controller,
          maxLines: 5,
          decoration: const InputDecoration(
            hintText: 'Enter notes here...',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          FilledButton(onPressed: () => Navigator.pop(context, controller.text), child: const Text('Save')),
        ],
      ),
    );

    if (newNotes != null && newNotes != _currentLead.notes) {
      try {
        final updatedLead = _currentLead.copyWith(notes: newNotes);
        await ref.read(leadRepositoryProvider).updateLead(updatedLead);
        setState(() {
          _currentLead = updatedLead;
        });
        ref.invalidate(leadsProvider);
      } catch (e) {
        if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error updating notes: $e')));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Lead Details'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: CircleAvatar(
                radius: 48,
                backgroundColor: theme.colorScheme.primaryContainer,
                child: Text(
                  _currentLead.fullName.isNotEmpty ? _currentLead.fullName.substring(0, 1).toUpperCase() : '?',
                  style: theme.textTheme.displayMedium?.copyWith(
                    color: theme.colorScheme.onPrimaryContainer,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              _currentLead.fullName,
              style: theme.textTheme.displaySmall,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              _currentLead.companyName ?? 'No Company Provided',
              style: theme.textTheme.titleMedium?.copyWith(color: Colors.grey),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (_currentLead.phone != null && _currentLead.phone!.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: IconButton.filled(
                      onPressed: () async {
                        final Uri launchUri = Uri(scheme: 'tel', path: _currentLead.phone!);
                        try {
                          await launchUrl(launchUri);
                        } catch (e) {
                          debugPrint('Could not launch $launchUri');
                        }
                      },
                      icon: const Icon(LucideIcons.phone),
                      style: IconButton.styleFrom(
                        backgroundColor: theme.colorScheme.primaryContainer,
                        foregroundColor: theme.colorScheme.onPrimaryContainer,
                        padding: const EdgeInsets.all(16),
                      ),
                    ),
                  ),
                if (_currentLead.email != null && _currentLead.email!.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: IconButton.filled(
                      onPressed: () async {
                        final Uri launchUri = Uri(scheme: 'mailto', path: _currentLead.email!);
                        try {
                          await launchUrl(launchUri);
                        } catch (e) {
                          debugPrint('Could not launch $launchUri');
                        }
                      },
                      icon: const Icon(LucideIcons.mail),
                      style: IconButton.styleFrom(
                        backgroundColor: theme.colorScheme.secondaryContainer,
                        foregroundColor: theme.colorScheme.onSecondaryContainer,
                        padding: const EdgeInsets.all(16),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 24),
            const Divider(),
            const SizedBox(height: 24),
            _buildInfoRow(context, LucideIcons.mail, 'Email', _currentLead.email ?? 'No email'),
            const SizedBox(height: 16),
            _buildInfoRow(context, LucideIcons.phone, 'Phone', _currentLead.phone ?? 'No phone'),
            const SizedBox(height: 16),
            _buildInfoRow(context, LucideIcons.tag, 'Status', _currentLead.status.name.toUpperCase()),
            const SizedBox(height: 24),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(LucideIcons.fileText, color: Colors.grey, size: 20),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Notes', style: Theme.of(context).textTheme.labelMedium?.copyWith(color: Colors.grey)),
                          InkWell(
                            onTap: _editNotes,
                            child: const Padding(
                              padding: EdgeInsets.all(4.0),
                              child: Icon(LucideIcons.edit2, size: 16, color: Colors.grey),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _currentLead.notes?.isNotEmpty == true ? _currentLead.notes! : 'No notes added.',
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          fontStyle: _currentLead.notes?.isNotEmpty == true ? FontStyle.normal : FontStyle.italic,
                          color: _currentLead.notes?.isNotEmpty == true ? null : Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 32),
            ElevatedButton.icon(
              onPressed: _showStatusUpdateSheet,
              icon: const Icon(LucideIcons.refreshCcw),
              label: const Text('Update Status'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(BuildContext context, IconData icon, String label, String value) {
    final theme = Theme.of(context);
    return Row(
      children: [
        Icon(icon, color: Colors.grey, size: 20),
        const SizedBox(width: 16),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: theme.textTheme.labelMedium?.copyWith(color: Colors.grey),
            ),
            const SizedBox(height: 4),
            Text(
              value,
              style: theme.textTheme.bodyLarge,
            ),
          ],
        ),
      ],
    );
  }
}
