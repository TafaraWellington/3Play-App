class UserModel {
  final String id;
  final String? name;
  final String? email;
  final String? image;
  final String role;
  final String subscription;

  UserModel({
    required this.id,
    this.name,
    this.email,
    this.image,
    required this.role,
    required this.subscription,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as String,
      name: json['name'] as String?,
      email: json['email'] as String?,
      image: json['image'] as String?,
      role: (json['role'] as String?) ?? 'SINGLE',
      subscription: (json['subscription'] as String?) ?? 'FREE',
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'email': email,
    'image': image,
    'role': role,
    'subscription': subscription,
  };
}
