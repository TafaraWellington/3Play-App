import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/supabase_client.dart';

final swipeServiceProvider = Provider((ref) => SwipeService());

class SwipeService {
  /// Records a swipe. Returns the new match ID if a match was created, otherwise null.
  Future<String?> swipe({
    required String myProfileId,
    required String targetProfileId,
    required bool liked,
  }) async {
    try {
      await supabase.from('swipes').insert({
        'swiper_id': myProfileId,
        'swiped_id': targetProfileId,
        'liked': liked,
      });

      if (!liked) return null;

      // Check if a match was created by the trigger
      final matchData = await supabase
          .from('matches')
          .select('id')
          .or(
            'and(profile1_id.eq.$myProfileId,profile2_id.eq.$targetProfileId),'
            'and(profile1_id.eq.$targetProfileId,profile2_id.eq.$myProfileId)',
          )
          .maybeSingle();

      return matchData?['id'] as String?;
    } catch (e) {
      print('Swipe error: $e');
      return null;
    }
  }
}
