// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProfileModel _$ProfileModelFromJson(Map<String, dynamic> json) => ProfileModel(
  id: json['id'] as String,
  userId: json['userId'] as String,
  displayName: json['displayName'] as String,
  bio: json['bio'] as String?,
  location: json['location'] as String?,
  age: (json['age'] as num?)?.toInt(),
  orientation: json['orientation'] as String?,
  lookingFor: json['lookingFor'] as String?,
  photos: (json['photos'] as List<dynamic>?)?.map((e) => e as String).toList(),
);

Map<String, dynamic> _$ProfileModelToJson(ProfileModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'displayName': instance.displayName,
      'bio': instance.bio,
      'location': instance.location,
      'age': instance.age,
      'orientation': instance.orientation,
      'lookingFor': instance.lookingFor,
      'photos': instance.photos,
    };
