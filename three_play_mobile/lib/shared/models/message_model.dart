import 'package:json_annotation/json_annotation.dart';

part 'message_model.g.dart';

@JsonSerializable()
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

  factory MessageModel.fromJson(Map<String, dynamic> json) => _$MessageModelFromJson(json);
  Map<String, dynamic> toJson() => _$MessageModelToJson(this);
}
