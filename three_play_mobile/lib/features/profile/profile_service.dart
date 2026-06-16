import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/supabase_client.dart';
import '../../shared/models/profile_model.dart';

final profileServiceProvider = Provider((ref) => ProfileService());

class ProfileService {
  /// Returns the current user's profile, or null if not found.
  Future<ProfileModel?> getMyProfile() async {
    final userId = supabase.auth.currentUser?.id;
    if (userId == null) return null;
    try {
      final data = await supabase
          .from('profiles')
          .select()
          .eq('user_id', userId)
          .maybeSingle();
      if (data == null) return null;
      return ProfileModel.fromJson(data);
    } catch (e) {
      print('Get profile error: $e');
      return null;
    }
  }

  /// Creates or updates the current user's profile (upsert).
  Future<ProfileModel?> updateProfile({
    required String displayName,
    String? bio,
    String? location,
    String? lookingFor,
    String? role,
  }) async {
    final userId = supabase.auth.currentUser?.id;
    if (userId == null) return null;
    try {
      final data = await supabase
          .from('profiles')
          .upsert({
            'user_id': userId,
            'display_name': displayName,
            'bio': bio,
            'location': location,
            'looking_for': lookingFor,
            'role': role ?? 'SINGLE',
            'updated_at': DateTime.now().toIso8601String(),
          })
          .select()
          .single();
      return ProfileModel.fromJson(data);
    } catch (e) {
      print('Update profile error: $e');
      return null;
    }
  }

  /// Returns profiles this user has NOT yet swiped on, excluding themselves.
  Future<List<ProfileModel>> getDiscoverProfiles() async {
    final userId = supabase.auth.currentUser?.id;
    if (userId == null) return [];
    try {
      // Get my profile ID
      final myData = await supabase
          .from('profiles')
          .select('id')
          .eq('user_id', userId)
          .maybeSingle();
      if (myData == null) return [];
      final myProfileId = myData['id'] as String;

      // Profiles I already swiped
      final swipedRows = await supabase
          .from('swipes')
          .select('swiped_id')
          .eq('swiper_id', myProfileId);
      final swipedIds = (swipedRows as List)
          .map((r) => r['swiped_id'] as String)
          .toList();

      // All profiles except mine
      final rows = await supabase
          .from('profiles')
          .select()
          .neq('user_id', userId);

      return (rows as List)
          .map((r) => ProfileModel.fromJson(r))
          .where((p) => !swipedIds.contains(p.id))
          .toList();
    } catch (e) {
      print('Get discover profiles error: $e');
      return [];
    }
  }
}
