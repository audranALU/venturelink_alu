class UserModel {
  final String uid;
  final String name;
  final String email;
  final String role;
  final String bio;
  final List<String> skills;

  const UserModel({
    required this.uid,
    required this.name,
    required this.email,
    required this.role,
    this.bio = '',
    this.skills = const [],
  });

  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'name': name,
      'email': email,
      'role': role,
      'bio': bio,
      'skills': skills,
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      uid: map['uid'] ?? '',
      name: map['name'] ?? '',
      email: map['email'] ?? '',
      role: map['role'] ?? 'student',
      bio: map['bio'] ?? '',
      skills: List<String>.from(map['skills'] ?? []),
    );
  }
}