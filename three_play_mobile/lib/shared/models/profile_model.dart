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
  final String? role;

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
    this.role,
  });

  /// Parses both camelCase (legacy) and snake_case (Supabase) JSON.
  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    // photos can come as List<dynamic> or List<String>
    List<String>? photos;
    final rawPhotos = json['photos'];
    if (rawPhotos != null) {
      photos = List<String>.from(rawPhotos as List);
    }

    return ProfileModel(
      id: json['id'] as String,
      userId: (json['user_id'] ?? json['userId']) as String,
      displayName: (json['display_name'] ?? json['displayName']) as String,
      bio: json['bio'] as String?,
      location: json['location'] as String?,
      age: json['age'] as int?,
      orientation: json['orientation'] as String?,
      lookingFor: (json['looking_for'] ?? json['lookingFor']) as String?,
      photos: photos,
      role: json['role'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'user_id': userId,
    'display_name': displayName,
    'bio': bio,
    'location': location,
    'age': age,
    'orientation': orientation,
    'looking_for': lookingFor,
    'photos': photos,
    'role': role,
  };
}
