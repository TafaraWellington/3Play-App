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
  final bool isVerified;
  final List<String> interests;
  final Map<String, dynamic> basics;
  final Map<String, dynamic>? spotifyAnthem;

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
    this.isVerified = false,
    this.interests = const [],
    this.basics = const {},
    this.spotifyAnthem,
  });

  /// Parses both camelCase (legacy) and snake_case (Supabase) JSON.
  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    List<String>? photos;
    final rawPhotos = json['photos'];
    if (rawPhotos != null) {
      photos = List<String>.from(rawPhotos as List);
    }

    List<String> interests = [];
    final rawInterests = json['interests'];
    if (rawInterests != null) {
      interests = List<String>.from(rawInterests as List);
    }

    Map<String, dynamic> basicsMap = {};
    final rawBasics = json['basics'];
    if (rawBasics is Map) {
      basicsMap = Map<String, dynamic>.from(rawBasics);
    }

    Map<String, dynamic>? spotifyMap;
    final rawSpotify = json['spotify_anthem'];
    if (rawSpotify is Map) {
      spotifyMap = Map<String, dynamic>.from(rawSpotify);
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
      isVerified: (json['is_verified'] ?? json['isVerified']) as bool? ?? false,
      interests: interests,
      basics: basicsMap,
      spotifyAnthem: spotifyMap,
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
    'is_verified': isVerified,
    'interests': interests,
    'basics': basics,
    'spotify_anthem': spotifyAnthem,
  };
}
