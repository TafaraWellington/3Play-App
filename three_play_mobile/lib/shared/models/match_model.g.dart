// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'match_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MatchModel _$MatchModelFromJson(Map<String, dynamic> json) => MatchModel(
  id: json['id'] as String,
  profile1Id: json['profile1Id'] as String,
  profile2Id: json['profile2Id'] as String,
  createdAt: DateTime.parse(json['createdAt'] as String),
  otherProfile: json['otherProfile'] == null
      ? null
      : ProfileModel.fromJson(json['otherProfile'] as Map<String, dynamic>),
);

Map<String, dynamic> _$MatchModelToJson(MatchModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'profile1Id': instance.profile1Id,
      'profile2Id': instance.profile2Id,
      'createdAt': instance.createdAt.toIso8601String(),
      'otherProfile': instance.otherProfile,
    };
