import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/follow_up.dart';
import '../providers/supabase_provider.dart';

final followUpRepositoryProvider = Provider<FollowUpRepository>((ref) {
  final supabase = ref.watch(supabaseProvider);
  return FollowUpRepository(supabase);
});

class FollowUpRepository {
  final SupabaseClient _supabase;

  FollowUpRepository(this._supabase);

  Future<List<FollowUp>> getMyFollowUps() async {
    final userId = _supabase.auth.currentUser?.id;
    if (userId == null) return [];
    
    final response = await _supabase
        .from('follow_ups')
        .select('*, leads(*)')
        .eq('assigned_to', userId)
        .order('due_at', ascending: true);
        
    return (response as List<dynamic>).map((e) => FollowUp.fromJson(e)).toList();
  }
  
  Future<List<FollowUp>> getFollowUpsForLead(String leadId) async {
    final response = await _supabase
        .from('follow_ups')
        .select('*, leads(*)')
        .eq('lead_id', leadId)
        .order('due_at', ascending: true);
        
    return (response as List<dynamic>).map((e) => FollowUp.fromJson(e)).toList();
  }

  Future<FollowUp> createFollowUp({
    required String leadId,
    required String organizationId,
    required String assignedTo,
    required String title,
    String? notes,
    required DateTime dueAt,
  }) async {
    final userId = _supabase.auth.currentUser?.id;
    if (userId == null) throw Exception('User not logged in');

    final response = await _supabase.from('follow_ups').insert({
      'lead_id': leadId,
      'organization_id': organizationId,
      'assigned_to': assignedTo,
      'created_by': userId,
      'title': title,
      'notes': notes,
      'due_at': dueAt.toUtc().toIso8601String(),
      'status': 'pending',
    }).select().single();

    return FollowUp.fromJson(response);
  }

  Future<void> updateFollowUpStatus(String id, FollowUpStatus status) async {
    String statusStr = status.toString().split('.').last;
    await _supabase.from('follow_ups').update({
      'status': statusStr,
      if (status == FollowUpStatus.completed) 'completed_at': DateTime.now().toUtc().toIso8601String(),
      if (status == FollowUpStatus.cancelled) 'cancelled_at': DateTime.now().toUtc().toIso8601String(),
    }).eq('id', id);
  }
}
