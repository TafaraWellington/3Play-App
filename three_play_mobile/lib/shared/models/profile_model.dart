import 'package:json_annotation/json_annotation.dart';

part 'profile_model.g.dart';

@JsonSerializable()
class ProfileModel {
  final String id;
  final String userId;
  final String displayName;
  final String? bio;
  final String? location;
  final int? age;
  final String? orientation;
  final String? lookingFor;
  final List<String>? photos;

  ProfileModel({
    required this.id,
    required this.userId,
    required this.displayName,
    this.bio,
    this.location,
    this.age,
    this.orientation,
    this.lookingFor,
    this.photos,
  });

  factory ProfileModel.fromJson(Map<String, dynamic> json) => _$ProfileModelFromJson(json);
  Map<String, dynamic> toJson() => _$ProfileModelToJson(this);
}
