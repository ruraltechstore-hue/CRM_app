import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../models/lead.dart';
import '../../../repositories/lead_repository.dart';
import '../../../providers/user_profile_provider.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_text_field.dart';
import '../../../core/widgets/app_card.dart';
import '../../../core/utils/validators.dart';
import '../../teams/presentation/teams_screen.dart';
import '../../teams/presentation/team_details_screen.dart';
import '../../../models/team.dart';
import '../../../models/user_profile.dart';
import 'leads_list_screen.dart';

class CreateLeadScreen extends ConsumerStatefulWidget {
  const CreateLeadScreen({super.key});

  @override
  ConsumerState<CreateLeadScreen> createState() => _CreateLeadScreenState();
}

class _CreateLeadScreenState extends ConsumerState<CreateLeadScreen> {
  final _formKey = GlobalKey<FormState>();
  final _fullNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _companyController = TextEditingController();
  
  Team? _selectedTeam;
  UserProfile? _selectedAssignee;

  bool _isLoading = false;

  Future<void> _createLead() async {
    if (!_formKey.currentState!.validate()) return;

    final email = _emailController.text.trim();
    final phone = _phoneController.text.trim();
    
    if (email.isEmpty && phone.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please provide either an email or a phone number')),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      final currentUser = await ref.read(userProfileProvider.future);
      if (currentUser == null || currentUser.organizationId == null) {
        throw Exception('User or Organization not found');
      }

      final newLead = Lead(
        id: '', // Will be removed by repository to let DB auto-generate
        fullName: _fullNameController.text.trim(),
        email: email.isEmpty ? null : email,
        phone: phone.isEmpty ? null : phone,
        companyName: _companyController.text.trim().isEmpty ? null : _companyController.text.trim(),
        status: LeadStatus.newLead,
        priority: LeadPriority.medium,
      );

      final createdLead = await ref.read(leadRepositoryProvider).createLead(
        newLead,
        currentUser.organizationId!,
        currentUser.id,
      );
      
      if (_selectedTeam != null) {
        final assigneeId = _selectedAssignee?.id ?? _selectedTeam!.managerId ?? currentUser.id;
        await ref.read(leadRepositoryProvider).assignLead(
          createdLead.id,
          assigneeId,
          currentUser.id,
          teamId: _selectedTeam!.id,
        );
      }
      
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Lead created successfully')));
      ref.invalidate(leadsProvider); // Invalidate the leads list provider to refresh
      context.pop();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error: $e')));
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add New Lead'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: AppCard(
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AppTextField(
                  label: 'Full Name *',
                  controller: _fullNameController,
                  validator: (val) => val == null || val.isEmpty ? 'Required' : null,
                ),
                const SizedBox(height: 16),
                AppTextField(
                  label: 'Email',
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  validator: Validators.validateEmail,
                ),
                const SizedBox(height: 16),
                AppTextField(
                  label: 'Phone',
                  controller: _phoneController,
                  keyboardType: TextInputType.phone,
                  validator: Validators.validatePhone,
                ),
                const SizedBox(height: 16),
                AppTextField(
                  label: 'Company',
                  controller: _companyController,
                ),
                const SizedBox(height: 16),
                const Divider(),
                const SizedBox(height: 16),
                Text('Assignment (Optional)', style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 16),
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
                        });
                      },
                    );
                  },
                  loading: () => const CircularProgressIndicator(),
                  error: (e, st) => Text('Error loading teams: $e'),
                ),
                if (_selectedTeam != null) ...[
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
                const SizedBox(height: 32),
                AppButton(
                  text: 'Create Lead',
                  onPressed: _createLead,
                  isLoading: _isLoading,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
