import 'dart:convert';
import 'dart:typed_data';
import 'package:crypto/crypto.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../providers/supabase_provider.dart';
import '../models/user_profile.dart';
import '../models/team.dart';

final teamRepositoryProvider = Provider<TeamRepository>((ref) {
  final supabase = ref.watch(supabaseProvider);
  return TeamRepository(supabase);
});

class TeamRepository {
  final SupabaseClient _supabase;

  TeamRepository(this._supabase);

  Future<List<UserProfile>> getActiveMembers(String organizationId) async {
    final response = await _supabase
        .from('profiles')
        .select()
        .eq('organization_id', organizationId)
        .eq('is_active', true)
        .order('created_at');

    return (response as List<dynamic>)
        .map((e) => UserProfile.fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }

  Future<List<Map<String, dynamic>>> getPendingInvites(String organizationId) async {
    final response = await _supabase
        .from('invitations')
        .select()
        .eq('organization_id', organizationId)
        .eq('status', 'pending')
        .order('created_at', ascending: false);

    return List<Map<String, dynamic>>.from(response);
  }

  Future<void> inviteUser({
    required String organizationId,
    required String invitedById,
    required String email,
    required String fullName,
    required UserRole role,
  }) async {
    // Generate a random token
    final rawToken = DateTime.now().millisecondsSinceEpoch.toString() + email;
    // Hash it with sha256 to store in DB
    final tokenHash = sha256.convert(utf8.encode(rawToken)).toString();

    // Map UserRole to string for DB
    String roleStr;
    switch (role) {
      case UserRole.admin:
        roleStr = 'admin';
        break;
      case UserRole.manager:
        roleStr = 'manager';
        break;
      case UserRole.leadExecutive:
        roleStr = 'lead_executive';
        break;
    }

    await _supabase.from('invitations').insert({
      'organization_id': organizationId,
      'invited_by': invitedById,
      'email': email,
      'full_name': fullName,
      'role': roleStr,
      'token_hash': tokenHash,
      'status': 'pending',
    });
  }

  Future<void> provisionEmployee({
    required String email,
    required String password,
    required String fullName,
    required UserRole role,
    required String organizationId,
    String? teamId,
  }) async {
    String roleStr;
    switch (role) {
      case UserRole.admin:
        roleStr = 'admin';
        break;
      case UserRole.manager:
        roleStr = 'manager';
        break;
      case UserRole.leadExecutive:
        roleStr = 'lead_executive';
        break;
    }

    final response = await _supabase.rpc('provision_employee_account', params: {
      'p_email': email,
      'p_password': password,
      'p_full_name': fullName,
      'p_role': roleStr,
      'p_organization_id': organizationId,
      'p_team_id': teamId,
    });

    if (response == null) {
      throw Exception('Failed to provision employee account.');
    }
  }

  Future<List<Team>> getTeams(String organizationId) async {
    final response = await _supabase
        .from('teams')
        .select()
        .eq('organization_id', organizationId)
        .eq('is_active', true)
        .order('name');
    return (response as List<dynamic>).map((e) => Team.fromJson(e)).toList();
  }

  Future<List<Team>> getMyTeams() async {
    final userId = _supabase.auth.currentUser?.id;
    if (userId == null) return [];
    
    final response = await _supabase
        .from('team_members')
        .select('teams(*)')
        .eq('profile_id', userId)
        .eq('status', 'active');
        
    return (response as List<dynamic>)
        .map((e) => Team.fromJson(Map<String, dynamic>.from(e['teams'])))
        .toList();
  }

  Future<void> createTeam({
    required String organizationId,
    required String name,
    String? description,
    required String managerId,
    List<int>? coverImageBytes,
    String? coverImageExt,
  }) async {
    String? coverImageUrl;
    
    if (coverImageBytes != null && coverImageExt != null) {
      final fileName = '${DateTime.now().millisecondsSinceEpoch}.$coverImageExt';
      await _supabase.storage.from('team_covers').uploadBinary(
        fileName,
        Uint8List.fromList(coverImageBytes),
      );
      coverImageUrl = _supabase.storage.from('team_covers').getPublicUrl(fileName);
    }

    await _supabase.from('teams').insert({
      'organization_id': organizationId,
      'name': name,
      'description': description,
      'manager_id': managerId,
      if (coverImageUrl != null) 'cover_image_url': coverImageUrl,
    });
  }

  Future<void> updateTeam({
    required String teamId,
    required String name,
    String? description,
    required String managerId,
    List<int>? coverImageBytes,
    String? coverImageExt,
  }) async {
    String? coverImageUrl;
    
    if (coverImageBytes != null && coverImageExt != null) {
      final fileName = '${DateTime.now().millisecondsSinceEpoch}.$coverImageExt';
      await _supabase.storage.from('team_covers').uploadBinary(
        fileName,
        Uint8List.fromList(coverImageBytes),
      );
      coverImageUrl = _supabase.storage.from('team_covers').getPublicUrl(fileName);
    }

    final updates = {
      'name': name,
      'description': description,
      'manager_id': managerId,
    };
    if (coverImageUrl != null) {
      updates['cover_image_url'] = coverImageUrl;
    }

    await _supabase.from('teams').update(updates).eq('id', teamId);
  }

  Future<void> deleteTeam(String teamId) async {
    await _supabase.from('teams').update({'is_active': false}).eq('id', teamId);
  }

  Future<List<UserProfile>> getTeamMembers(String teamId) async {
    final response = await _supabase
        .from('team_members')
        .select('profiles(*)')
        .eq('team_id', teamId)
        .eq('status', 'active');
    
    return (response as List<dynamic>)
        .map((e) => UserProfile.fromJson(Map<String, dynamic>.from(e['profiles'])))
        .toList();
  }

  Future<void> addTeamMember(String teamId, String profileId) async {
    await _supabase.from('team_members').insert({
      'team_id': teamId,
      'profile_id': profileId,
      'status': 'active',
      'joined_at': DateTime.now().toIso8601String(),
    });
  }

  Future<void> removeTeamMember(String teamId, String profileId) async {
    await _supabase.from('team_members')
        .update({
          'status': 'removed',
          'left_at': DateTime.now().toIso8601String(),
        })
        .eq('team_id', teamId)
        .eq('profile_id', profileId)
        .eq('status', 'active');
  }
}
