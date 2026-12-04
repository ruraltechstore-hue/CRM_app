import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../models/user_profile.dart';
import 'supabase_provider.dart';

final userProfileProvider = FutureProvider<UserProfile?>((ref) async {
  final supabase = ref.watch(supabaseProvider);
  final authState = ref.watch(authStateProvider);
  final user = authState.value?.session?.user;

  if (user == null) {
    return null;
  }

  try {
    final response = await supabase
        .from('profiles')
        .select()
        .eq('id', user.id)
        .single();
    
    // Convert status and role to strings if they are not already, and add email
    final Map<String, dynamic> data = Map<String, dynamic>.from(response);
    data['email'] = user.email;

    return UserProfile.fromJson(data);
  } catch (e, st) {
    print('Error loading user profile: $e\n$st');
    throw Exception('Failed to load profile: $e');
  }
});
