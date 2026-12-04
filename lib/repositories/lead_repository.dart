import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/lead.dart';
import '../providers/supabase_provider.dart';

final leadRepositoryProvider = Provider<LeadRepository>((ref) {
  final supabase = ref.watch(supabaseProvider);
  return LeadRepository(supabase);
});

class LeadRepository {
  final SupabaseClient _supabase;

  LeadRepository(this._supabase);

  Future<List<Lead>> getRecentLeads({int limit = 5}) async {
    final response = await _supabase
        .from('leads')
        .select()
        .filter('archived_at', 'is', null)
        .order('created_at', ascending: false)
        .limit(limit);
    
    return (response as List).map((json) => Lead.fromJson(json)).toList();
  }

  Future<List<Lead>> getLeads() async {
    final response = await _supabase
        .from('leads')
        .select()
        .filter('archived_at', 'is', null)
        .order('created_at', ascending: false);
    
    return (response as List).map((json) => Lead.fromJson(json)).toList();
  }
  
  Future<Map<String, dynamic>> getDashboardMetrics() async {
    // In a real scenario, this would likely be an RPC call to an edge function
    // or a specialized view. For now, we'll fetch basic counts.
    final totalLeadsResponse = await _supabase.from('leads').select('id').count(CountOption.exact);
    final totalEmployeesResponse = await _supabase.from('profiles').select('id').count(CountOption.exact);
    final convertedLeadsResponse = await _supabase.from('leads').select('id').eq('status', 'converted').count(CountOption.exact);
    
    // Active leads (not lost, not converted, not disqualified)
    final activeLeadsResponse = await _supabase.from('leads').select('id')
        .filter('archived_at', 'is', null)
        .not('status', 'in', '("converted","lost","not_interested")')
        .count(CountOption.exact);
    
    final total = totalLeadsResponse.count;
    final converted = convertedLeadsResponse.count;
    
    return {
      'total_leads': total,
      'total_employees': totalEmployeesResponse.count,
      'conversion_rate': total > 0 ? (converted / total) * 100 : 0.0,
      'active_leads': activeLeadsResponse.count,
    };
  }

  Future<List<Lead>> insertLeads(List<Lead> leads, String organizationId, String createdBy) async {
    if (leads.isEmpty) return [];
    
    final payload = leads.map((l) {
      final json = l.toJson();
      // Remove fields that might cause issues on insert if null or handled by default
      json.remove('created_at');
      json.remove('updated_at');
      json.remove('assigned_to');
      json.remove('next_follow_up');
      json['organization_id'] = organizationId;
      json['created_by'] = createdBy;
      return json;
    }).toList();

    final response = await _supabase.from('leads').insert(payload).select();
    return (response as List).map((json) => Lead.fromJson(json)).toList();
  }

  Future<Lead> createLead(Lead lead, String organizationId, String createdBy) async {
    final json = lead.toJson();
    json.remove('created_at');
    json.remove('updated_at');
    json.remove('assigned_to');
    json.remove('next_follow_up');
    json['organization_id'] = organizationId;
    json['created_by'] = createdBy;
    // Ensure id is not sent so the DB generates it
    if (json['id'] == '') json.remove('id');
    
    final response = await _supabase.from('leads').insert(json).select().single();
    return Lead.fromJson(response);
  }

  Future<void> updateLead(Lead lead) async {
    final json = lead.toJson();
    json.remove('created_at');
    json.remove('updated_at');
    json.remove('assigned_to');
    json.remove('next_follow_up');
    json.remove('organization_id'); // Don't change org id
    
    await _supabase.from('leads').update(json).eq('id', lead.id);
  }

  Future<void> archiveLead(String leadId) async {
    await _supabase.from('leads').update({'archived_at': DateTime.now().toUtc().toIso8601String()}).eq('id', leadId);
  }

  Future<void> updateLeadStatus(String leadId, LeadStatus status, String changedByUserId, {String? notes}) async {
    // We use the RPC `update_lead_status` created in migration 004
    String statusStr = status.toString().split('.').last;
    // Map dart enum values to DB enum strings
    if (status == LeadStatus.newLead) statusStr = 'new';
    if (status == LeadStatus.notInterested) statusStr = 'not_interested';
    if (status == LeadStatus.notConnected) statusStr = 'not_connected';
    if (status == LeadStatus.followUp) statusStr = 'follow_up';
    if (status == LeadStatus.onHold) statusStr = 'on_hold';
    
    await _supabase.rpc('update_lead_status', params: {
      'p_lead_id': leadId,
      'p_new_status': statusStr,
      'p_changed_by': changedByUserId,
      'p_notes': notes,
    });
  }

  Future<void> assignLead(String leadId, String assignedTo, String assignedBy, {String? teamId, String? notes}) async {
    // We use the RPC `assign_lead` created in migration 004
    await _supabase.rpc('assign_lead', params: {
      'p_lead_id': leadId,
      'p_assigned_to': assignedTo,
      'p_assigned_by': assignedBy,
      'p_team_id': teamId,
      'p_notes': notes,
    });
  }

  Future<void> bulkAssignLeads(List<String> leadIds, String assignedTo, String assignedBy, {String? teamId, String? notes}) async {
    await _supabase.rpc('bulk_assign_leads', params: {
      'p_lead_ids': leadIds,
      'p_assigned_to': assignedTo,
      'p_assigned_by': assignedBy,
      'p_team_id': teamId,
      'p_notes': notes,
    });
  }

  Future<void> logInteraction({
    required String leadId,
    required String organizationId,
    required String performedBy,
    required String interactionType,
    required String notes,
  }) async {
    await _supabase.from('lead_interactions').insert({
      'lead_id': leadId,
      'organization_id': organizationId,
      'performed_by': performedBy,
      'interaction_type': interactionType,
      'notes': notes,
    });
  }
}
