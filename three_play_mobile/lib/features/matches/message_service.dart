import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/supabase_client.dart';
import '../../shared/models/message_model.dart';

final messageServiceProvider = Provider((ref) => MessageService());

class MessageService {
  /// Returns all messages for a given match, ordered oldest-first.
  Future<List<MessageModel>> getMessages(String matchId) async {
    try {
      final rows = await supabase
          .from('messages')
          .select()
          .eq('match_id', matchId)
          .order('created_at');
      return (rows as List).map((r) => MessageModel.fromJson(r)).toList();
    } catch (e) {
      print('Get messages error: $e');
      return [];
    }
  }

  /// Sends a new message in a match.
  Future<void> sendMessage({
    required String matchId,
    required String senderProfileId,
    required String content,
  }) async {
    await supabase.from('messages').insert({
      'match_id': matchId,
      'sender_id': senderProfileId,
      'content': content,
    });
  }

  /// Real-time stream of new messages for a match.
  Stream<List<MessageModel>> messagesStream(String matchId) {
    return supabase
        .from('messages')
        .stream(primaryKey: ['id'])
        .eq('match_id', matchId)
        .order('created_at')
        .map((rows) => rows.map((r) => MessageModel.fromJson(r)).toList());
  }
}
