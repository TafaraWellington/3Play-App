import 'package:json_annotation/json_annotation.dart';
import 'profile_model.dart';

part 'match_model.g.dart';

@JsonSerializable()
class MatchModel {
  final String id;
  final String profile1Id;
  final String profile2Id;
  final DateTime createdAt;
  final ProfileModel? otherProfile; // Added for UI convenience

  MatchModel({
    required this.id,
    required this.profile1Id,
    required this.profile2Id,
    required this.createdAt,
    this.otherProfile,
  });

  factory MatchModel.fromJson(Map<String, dynamic> json) => _$MatchModelFromJson(json);
  Map<String, dynamic> toJson() => _$MatchModelToJson(this);
}
