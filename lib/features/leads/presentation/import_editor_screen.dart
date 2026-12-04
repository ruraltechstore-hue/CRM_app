import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:uuid/uuid.dart';

import '../../../models/lead.dart';
import '../../../repositories/lead_repository.dart';
import '../../../providers/user_profile_provider.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/utils/validators.dart';
import '../data/csv_import_service.dart';
import '../../teams/presentation/teams_screen.dart';
import '../../teams/presentation/team_details_screen.dart';
import '../../../models/team.dart';
import '../../../models/user_profile.dart';
import 'leads_list_screen.dart';

class LeadImportEditorScreen extends ConsumerStatefulWidget {
  final CsvImportData importData;

  const LeadImportEditorScreen({super.key, required this.importData});

  @override
  ConsumerState<LeadImportEditorScreen> createState() => _LeadImportEditorScreenState();
}

class _LeadImportEditorScreenState extends ConsumerState<LeadImportEditorScreen> {
  int _currentStep = 0;
  bool _isLoading = false;

  // Mappings: CRM Field -> CSV Header
  String? _nameHeader;
  String? _emailHeader;
  String? _phoneHeader;
  String? _companyHeader;

  List<Lead> _parsedLeads = [];
  List<bool> _leadValidations = [];
  
  Team? _selectedTeam;
  UserProfile? _selectedAssignee;
  bool _distributeEvenly = false;

  @override
  void initState() {
    super.initState();
    _autoMapHeaders();
  }

  void _autoMapHeaders() {
    final lowerHeaders = widget.importData.headers.map((h) => h.toLowerCase()).toList();
    
    int nameIdx = lowerHeaders.indexWhere((h) => h.contains('name') && !h.contains('company'));
    int emailIdx = lowerHeaders.indexWhere((h) => h.contains('email'));
    int phoneIdx = lowerHeaders.indexWhere((h) => h.contains('phone') || h.contains('mobile') || h.contains('contact'));
    int companyIdx = lowerHeaders.indexWhere((h) => h.contains('company') || h.contains('org'));

    if (nameIdx != -1) _nameHeader = widget.importData.headers[nameIdx];
    if (emailIdx != -1) _emailHeader = widget.importData.headers[emailIdx];
    if (phoneIdx != -1) _phoneHeader = widget.importData.headers[phoneIdx];
    if (companyIdx != -1) _companyHeader = widget.importData.headers[companyIdx];
  }

  void _generatePreview() {
    final nameIdx = widget.importData.headers.indexOf(_nameHeader ?? '');
    final emailIdx = widget.importData.headers.indexOf(_emailHeader ?? '');
    final phoneIdx = widget.importData.headers.indexOf(_phoneHeader ?? '');
    final companyIdx = widget.importData.headers.indexOf(_companyHeader ?? '');

    _parsedLeads.clear();
    _leadValidations.clear();

    for (var row in widget.importData.rows) {
      final name = nameIdx != -1 && row.length > nameIdx ? row[nameIdx].toString().trim() : '';
      final email = emailIdx != -1 && row.length > emailIdx ? row[emailIdx].toString().trim() : '';
      final phone = phoneIdx != -1 && row.length > phoneIdx ? row[phoneIdx].toString().trim() : '';
      final company = companyIdx != -1 && row.length > companyIdx ? row[companyIdx].toString().trim() : '';

      final lead = Lead(
        id: const Uuid().v4(),
        fullName: name,
        email: email.isNotEmpty ? email : null,
        phone: phone.isNotEmpty ? phone : null,
        companyName: company.isNotEmpty ? company : null,
        status: LeadStatus.newLead,
        priority: LeadPriority.medium,
      );

      bool isValid = name.isNotEmpty && 
                     (lead.email != null || lead.phone != null) &&
                     Validators.isValidEmail(lead.email) &&
                     Validators.isValidPhone(lead.phone);

      _parsedLeads.add(lead);
      _leadValidations.add(isValid);
    }
  }

  Future<void> _submitImport() async {
    final validLeads = <Lead>[];
    for (int i = 0; i < _parsedLeads.length; i++) {
      if (_leadValidations[i]) {
        validLeads.add(_parsedLeads[i]);
      }
    }

    if (validLeads.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('No valid leads to import.')));
      return;
    }

    setState(() => _isLoading = true);

    try {
      final userProfile = await ref.read(userProfileProvider.future);
      if (userProfile == null || userProfile.organizationId == null) {
        throw Exception('User profile or organization missing.');
      }

      final insertedLeads = await ref.read(leadRepositoryProvider).insertLeads(
        validLeads, 
        userProfile.organizationId!,
        userProfile.id,
      );
      
      if (_selectedTeam != null && insertedLeads.isNotEmpty) {
        if (_distributeEvenly) {
          final members = await ref.read(teamMembersProvider(_selectedTeam!.id).future);
          final eligible = members.where((m) => m.role == UserRole.leadExecutive).toList();
          
          if (eligible.isEmpty) {
            await ref.read(leadRepositoryProvider).bulkAssignLeads(
              insertedLeads.map((l) => l.id).toList(),
              _selectedTeam!.managerId ?? userProfile.id,
              userProfile.id,
              teamId: _selectedTeam!.id,
            );
          } else {
            // Group by member for bulk assignment
            final Map<String, List<String>> chunks = { for (var m in eligible) m.id: [] };
            for (var i = 0; i < insertedLeads.length; i++) {
              final assignee = eligible[i % eligible.length];
              chunks[assignee.id]!.add(insertedLeads[i].id);
            }
            for (final entry in chunks.entries) {
              if (entry.value.isNotEmpty) {
                await ref.read(leadRepositoryProvider).bulkAssignLeads(
                  entry.value,
                  entry.key,
                  userProfile.id,
                  teamId: _selectedTeam!.id,
                );
              }
            }
          }
        } else {
          final assigneeId = _selectedAssignee?.id ?? _selectedTeam!.managerId ?? userProfile.id;
          await ref.read(leadRepositoryProvider).bulkAssignLeads(
            insertedLeads.map((l) => l.id).toList(),
            assigneeId,
            userProfile.id,
            teamId: _selectedTeam!.id,
          );
        }
      }
      
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Imported ${validLeads.length} leads successfully!')));
      ref.invalidate(leadsProvider);
      context.pop(); // Go back to leads list
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Import error: $e')));
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _editLeadInline(int index) {
    // Simple inline editor dialog
    final lead = _parsedLeads[index];
    final nameCtrl = TextEditingController(text: lead.fullName);
    final emailCtrl = TextEditingController(text: lead.email ?? '');
    final phoneCtrl = TextEditingController(text: lead.phone ?? '');
    final companyCtrl = TextEditingController(text: lead.companyName ?? '');

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Edit Row'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(controller: nameCtrl, decoration: const InputDecoration(labelText: 'Full Name *')),
                const SizedBox(height: 8),
                TextField(controller: emailCtrl, decoration: const InputDecoration(labelText: 'Email')),
                const SizedBox(height: 8),
                TextField(controller: phoneCtrl, decoration: const InputDecoration(labelText: 'Phone')),
                const SizedBox(height: 8),
                TextField(controller: companyCtrl, decoration: const InputDecoration(labelText: 'Company')),
              ],
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
            ElevatedButton(
              onPressed: () {
                final name = nameCtrl.text.trim();
                final email = emailCtrl.text.trim();
                final phone = phoneCtrl.text.trim();
                
                final updatedLead = lead.copyWith(
                  fullName: name,
                  email: email.isEmpty ? null : email,
                  phone: phone.isEmpty ? null : phone,
                  companyName: companyCtrl.text.trim().isEmpty ? null : companyCtrl.text.trim(),
                );

                bool isValid = name.isNotEmpty && 
                               (updatedLead.email != null || updatedLead.phone != null) &&
                               Validators.isValidEmail(updatedLead.email) &&
                               Validators.isValidPhone(updatedLead.phone);
                
                setState(() {
                  _parsedLeads[index] = updatedLead;
                  _leadValidations[index] = isValid;
                });
                
                Navigator.pop(context);
              },
              child: const Text('Save'),
            ),
          ],
        );
      },
    );
  }

  Widget _buildMappingStep() {
    final theme = Theme.of(context);
    final headers = [null, ...widget.importData.headers]; // allow null (unmapped)

    Widget mappingDropdown(String label, String? currentValue, ValueChanged<String?> onChanged) {
      return Padding(
        padding: const EdgeInsets.only(bottom: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(label, style: theme.textTheme.titleMedium),
            const SizedBox(height: 8),
            DropdownButtonFormField<String?>(
              value: currentValue,
              isExpanded: true,
              decoration: const InputDecoration(border: OutlineInputBorder()),
              items: headers.map((h) {
                return DropdownMenuItem<String?>(
                  value: h,
                  child: Text(h ?? '-- Ignore --'),
                );
              }).toList(),
              onChanged: onChanged,
            ),
          ],
        ),
      );
    }

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('Map CSV Columns', style: theme.textTheme.titleLarge),
          const SizedBox(height: 8),
          const Text('Match your CSV headers to the CRM fields. Full Name is required.'),
          const SizedBox(height: 24),
          mappingDropdown('Full Name *', _nameHeader, (val) => setState(() => _nameHeader = val)),
          mappingDropdown('Email', _emailHeader, (val) => setState(() => _emailHeader = val)),
          mappingDropdown('Phone', _phoneHeader, (val) => setState(() => _phoneHeader = val)),
          mappingDropdown('Company', _companyHeader, (val) => setState(() => _companyHeader = val)),
        ],
      ),
    );
  }

  Widget _buildPreviewStep() {
    final theme = Theme.of(context);
    int invalidCount = _leadValidations.where((v) => !v).length;
    int validCount = _parsedLeads.length - invalidCount;

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text('Data Preview', style: theme.textTheme.titleLarge),
              Text(
                '$validCount Valid, $invalidCount Invalid',
                style: theme.textTheme.titleMedium?.copyWith(
                  color: invalidCount > 0 ? Colors.red : Colors.green,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          const Text('Review your leads. Red rows are missing required data or contain invalid formats (e.g. bad email). Invalid rows will be skipped upon import.'),
          const SizedBox(height: 16),
          Expanded(
            child: ListView.builder(
              itemCount: _parsedLeads.length,
              itemBuilder: (context, index) {
                final lead = _parsedLeads[index];
                final isValid = _leadValidations[index];

                return Card(
                  color: isValid ? theme.cardColor : Colors.red.shade50,
                  child: ListTile(
                    leading: Icon(
                      isValid ? LucideIcons.checkCircle : LucideIcons.alertCircle,
                      color: isValid ? Colors.green : Colors.red,
                    ),
                    title: Text(lead.fullName.isEmpty ? '(No Name)' : lead.fullName),
                    subtitle: Text('${lead.email ?? 'No email'} | ${lead.phone ?? 'No phone'} | ${lead.companyName ?? 'No company'}'),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(LucideIcons.edit2, size: 20),
                          onPressed: () => _editLeadInline(index),
                        ),
                        IconButton(
                          icon: const Icon(LucideIcons.trash2, size: 20, color: Colors.red),
                          onPressed: () {
                            setState(() {
                              _parsedLeads.removeAt(index);
                              _leadValidations.removeAt(index);
                            });
                          },
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAssignmentStep() {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('Assignment (Optional)', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 8),
          const Text('Assign all valid leads to a specific team and member. You can also distribute leads evenly among team members.'),
          const SizedBox(height: 24),
          ref.watch(teamsProvider).when(
            data: (teams) {
              return DropdownButtonFormField<Team>(
                value: _selectedTeam,
                decoration: const InputDecoration(
                  labelText: 'Select Team',
                  border: OutlineInputBorder(),
                ),
                items: teams.map((t) => DropdownMenuItem(value: t, child: Text(t.name))).toList(),
                onChanged: (val) {
                  setState(() {
                    _selectedTeam = val;
                    _selectedAssignee = null;
                    _distributeEvenly = false;
                  });
                },
              );
            },
            loading: () => const CircularProgressIndicator(),
            error: (e, st) => Text('Error loading teams: $e'),
          ),
          if (_selectedTeam != null) ...[
            const SizedBox(height: 16),
            SwitchListTile(
              title: const Text('Distribute evenly among team members'),
              value: _distributeEvenly,
              onChanged: (val) {
                setState(() {
                  _distributeEvenly = val;
                  if (val) _selectedAssignee = null;
                });
              },
            ),
            if (!_distributeEvenly) ...[
              const SizedBox(height: 16),
              ref.watch(teamMembersProvider(_selectedTeam!.id)).when(
                data: (members) {
                  final eligible = members.where((m) => m.role == UserRole.leadExecutive).toList();
                  return DropdownButtonFormField<UserProfile?>(
                    value: _selectedAssignee,
                    decoration: const InputDecoration(
                      labelText: 'Select Assignee (Optional)',
                      border: OutlineInputBorder(),
                    ),
                    items: [
                      const DropdownMenuItem<UserProfile?>(
                        value: null,
                        child: Text('Unassigned (Assigned to Manager)'),
                      ),
                      ...eligible.map((m) => DropdownMenuItem<UserProfile?>(
                        value: m, 
                        child: Text(m.fullName ?? m.email ?? 'Unknown')
                      )).toList(),
                    ],
                    onChanged: (val) {
                      setState(() {
                        _selectedAssignee = val;
                      });
                    },
                  );
                },
                loading: () => const CircularProgressIndicator(),
                error: (e, st) => Text('Error loading members: $e'),
              ),
            ],
          ],
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('CSV Import Editor'),
      ),
      body: Stepper(
        type: StepperType.vertical,
        currentStep: _currentStep,
        onStepContinue: () {
          if (_currentStep == 0) {
            if (_nameHeader == null) {
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Full Name mapping is required!')));
              return;
            }
            _generatePreview();
            setState(() => _currentStep = 1);
          } else if (_currentStep == 1) {
            setState(() => _currentStep = 2);
          } else {
            _submitImport();
          }
        },
        onStepCancel: () {
          if (_currentStep > 0) {
            setState(() => _currentStep -= 1);
          } else {
            context.pop();
          }
        },
        controlsBuilder: (context, details) {
          return Padding(
            padding: const EdgeInsets.only(top: 24.0),
            child: Row(
              children: [
                Expanded(
                  child: AppButton(
                    text: _currentStep < 2 ? 'Next' : 'Import Valid Leads',
                    onPressed: _isLoading ? null : details.onStepContinue,
                    isLoading: _isLoading,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: OutlinedButton(
                    onPressed: _isLoading ? null : details.onStepCancel,
                    child: Text(_currentStep == 0 ? 'Cancel' : 'Back'),
                  ),
                ),
              ],
            ),
          );
        },
        steps: [
          Step(
            title: const Text('Map Columns'),
            content: _buildMappingStep(),
            isActive: _currentStep >= 0,
            state: _currentStep > 0 ? StepState.complete : StepState.indexed,
          ),
          Step(
            title: const Text('Preview & Edit'),
            content: ConstrainedBox(
              constraints: const BoxConstraints(maxHeight: 400),
              child: _buildPreviewStep(),
            ),
            isActive: _currentStep >= 1,
            state: _currentStep > 1 ? StepState.complete : StepState.indexed,
          ),
          Step(
            title: const Text('Assign'),
            content: _buildAssignmentStep(),
            isActive: _currentStep >= 2,
          ),
        ],
      ),
    );
  }
}
