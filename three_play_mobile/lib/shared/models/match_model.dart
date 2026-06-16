import 'profile_model.dart';

class MatchModel {
  final String id;
  final String profile1Id;
  final String profile2Id;
  final DateTime createdAt;
  final ProfileModel? otherProfile;

  MatchModel({
    required this.id,
    required this.profile1Id,
    required this.profile2Id,
    required this.createdAt,
    this.otherProfile,
  });

  factory MatchModel.fromJson(Map<String, dynamic> json, {ProfileModel? otherProfile}) {
    return MatchModel(
      id: json['id'] as String,
      profile1Id: (json['profile1_id'] ?? json['profile1Id']) as String,
      profile2Id: (json['profile2_id'] ?? json['profile2Id']) as String,
      createdAt: DateTime.parse(json['created_at'] ?? json['createdAt'] as String),
      otherProfile: otherProfile,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'profile1_id': profile1Id,
    'profile2_id': profile2Id,
    'created_at': createdAt.toIso8601String(),
  };
}
