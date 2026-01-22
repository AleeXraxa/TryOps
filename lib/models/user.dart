class User {
  final String uid;
  final String email;
  final String role;
  final String fullName;

  User({
    required this.uid,
    required this.email,
    required this.role,
    required this.fullName,
  });

  factory User.fromMap(Map<String, dynamic> data, String uid) {
    return User(
      uid: uid,
      email: data['email'] ?? '',
      role: data['role'] ?? 'employee',
      fullName: data['fullName'] ?? '',
    );
  }
}
