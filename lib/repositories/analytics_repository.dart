import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../providers/supabase_provider.dart';

final analyticsRepositoryProvider = Provider<AnalyticsRepository>((ref) {
  final supabase = ref.watch(supabaseProvider);
  return AnalyticsRepository(supabase);
});

class AnalyticsRepository {
  final SupabaseClient _supabase;

  AnalyticsRepository(this._supabase);

  Future<Map<String, dynamic>> getAdminDashboard() async {
    final response = await _supabase.rpc('analytics_admin_dashboard');
    return response == null ? {} : response as Map<String, dynamic>;
  }

  Future<List<Map<String, dynamic>>> getAdminTeamPerformance() async {
    final response = await _supabase.rpc('analytics_admin_team_performance');
    if (response == null) return [];
    return List<Map<String, dynamic>>.from(response);
  }

  Future<Map<String, dynamic>> getManagerDashboard() async {
    final response = await _supabase.rpc('analytics_manager_dashboard');
    return response == null ? {} : response as Map<String, dynamic>;
  }

  Future<List<Map<String, dynamic>>> getManagerEmployeeWorkload() async {
    final response = await _supabase.rpc('analytics_manager_employee_workload');
    if (response == null) return [];
    return List<Map<String, dynamic>>.from(response);
  }
}
