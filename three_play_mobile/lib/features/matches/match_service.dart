import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/supabase_client.dart';
import '../../shared/models/match_model.dart';
import '../../shared/models/profile_model.dart';

final matchServiceProvider = Provider((ref) => MatchService());

class MatchService {
  /// Returns all matches for the current user, with the other profile embedded.
  Future<List<MatchModel>> getMyMatches() async {
    final userId = supabase.auth.currentUser?.id;
    if (userId == null) return [];
    try {
      // Get my profile
      final myData = await supabase
          .from('profiles')
          .select('id')
          .eq('user_id', userId)
          .maybeSingle();
      if (myData == null) return [];
      final myProfileId = myData['id'] as String;

      // Get all matches I'm part of
      final rows = await supabase
          .from('matches')
          .select()
          .or('profile1_id.eq.$myProfileId,profile2_id.eq.$myProfileId')
          .order('created_at', ascending: false);

      final matches = <MatchModel>[];
      for (final row in (rows as List)) {
        final otherProfileId = row['profile1_id'] == myProfileId
            ? row['profile2_id'] as String
            : row['profile1_id'] as String;

        final profileData = await supabase
            .from('profiles')
            .select()
            .eq('id', otherProfileId)
            .maybeSingle();

        final otherProfile =
            profileData != null ? ProfileModel.fromJson(profileData) : null;

        matches.add(MatchModel.fromJson(row, otherProfile: otherProfile));
      }
      return matches;
    } catch (e) {
      print('Get matches error: $e');
      return [];
    }
  }
}
