import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../models/lead.dart';
import '../../../../providers/user_profile_provider.dart';
import '../../../../repositories/lead_repository.dart';

class LogInteractionDialog extends ConsumerStatefulWidget {
  final Lead lead;

  const LogInteractionDialog({super.key, required this.lead});

  @override
  ConsumerState<LogInteractionDialog> createState() => _LogInteractionDialogState();
}

class _LogInteractionDialogState extends ConsumerState<LogInteractionDialog> {
  final _notesController = TextEditingController();
  String _interactionType = 'call';
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Log Interaction'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            DropdownButtonFormField<String>(
              initialValue: _interactionType,
              decoration: const InputDecoration(
                labelText: 'Interaction Type',
                border: OutlineInputBorder(),
              ),
              items: const [
                DropdownMenuItem(value: 'call', child: Text('Call')),
                DropdownMenuItem(value: 'email', child: Text('Email')),
                DropdownMenuItem(value: 'meeting', child: Text('Meeting')),
                DropdownMenuItem(value: 'whatsapp', child: Text('WhatsApp')),
              ],
              onChanged: (value) {
                if (value != null) {
                  setState(() {
                    _interactionType = value;
                  });
                }
              },
            ),
            const SizedBox(height: 16),
            AppTextField(
              label: 'Notes',
              hint: 'Summarize the interaction...',
              controller: _notesController,
              maxLines: 4,
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: _isLoading
              ? null
              : () async {
                  if (_notesController.text.trim().isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Please enter notes')),
                    );
                    return;
                  }

                  setState(() => _isLoading = true);

                  try {
                    final currentUser = await ref.read(userProfileProvider.future);
                    if (!context.mounted) return;
                    if (currentUser == null || currentUser.organizationId == null) {
                      setState(() => _isLoading = false);
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('User profile not found')),
                      );
                      return;
                    }
                    
                    await ref.read(leadRepositoryProvider).logInteraction(
                      leadId: widget.lead.id,
                      organizationId: currentUser.organizationId!,
                      performedBy: currentUser.id,
                      interactionType: _interactionType,
                      notes: _notesController.text.trim(),
                    );

                    if (!context.mounted) return;
                    Navigator.pop(context, true);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Interaction logged successfully')),
                    );
                  } catch (e) {
                    if (!context.mounted) return;
                    setState(() => _isLoading = false);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Error: $e')),
                    );
                  }
                },
          child: _isLoading ? const SizedBox.square(dimension: 20, child: CircularProgressIndicator(strokeWidth: 2)) : const Text('Log Interaction'),
        ),
      ],
    );
  }
}
