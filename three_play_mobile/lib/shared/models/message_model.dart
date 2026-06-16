class MessageModel {
  final String id;
  final String content;
  final DateTime createdAt;
  final String senderId;
  final String matchId;

  MessageModel({
    required this.id,
    required this.content,
    required this.createdAt,
    required this.senderId,
    required this.matchId,
  });

  factory MessageModel.fromJson(Map<String, dynamic> json) {
    return MessageModel(
      id: json['id'] as String,
      content: json['content'] as String,
      createdAt: DateTime.parse(json['created_at'] ?? json['createdAt'] as String),
      senderId: (json['sender_id'] ?? json['senderId']) as String,
      matchId: (json['match_id'] ?? json['matchId']) as String,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'content': content,
    'created_at': createdAt.toIso8601String(),
    'sender_id': senderId,
    'match_id': matchId,
  };
}
