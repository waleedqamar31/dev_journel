class UserModel {
  final String id;
  final String name;
  final String email;
  final String bio;
  final String imgUrl;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.bio,
    required this.imgUrl,
  });

  factory UserModel.fromJson(Map<String, dynamic> json, String id) {
    return UserModel(
      id: id,
      name: json['name'] as String? ?? '',
      email: json['email'] as String? ?? '',
      bio: json['bio'] as String? ?? '',
      imgUrl: json['imgUrl'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {'name': name, 'email': email, 'bio': bio, 'imgUrl': imgUrl};
  }
}
