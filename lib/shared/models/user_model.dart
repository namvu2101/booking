class UserModel {
  final String uid;
  final String email;
  final String? displayName;
  final String? photoURL;
  final String role; // 'user' or 'admin'

  UserModel({
    required this.uid,
    required this.email,
    this.displayName,
    this.photoURL,
    this.role = 'user',
  });

  factory UserModel.fromMap(Map<String, dynamic> data, String uid) {
    return UserModel(
      uid: uid,
      email: data['email'] ?? '',
      displayName: data['displayName'],
      photoURL: data['photoURL'],
      role: data['role'] ?? 'user',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'email': email,
      'displayName': displayName,
      'photoURL': photoURL,
      'role': role,
    };
  }
}
