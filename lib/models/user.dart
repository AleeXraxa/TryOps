import 'package:cloud_firestore/cloud_firestore.dart';

class User {
  final String uid;
  final String email;
  final String role;
  final String fullName;
  final DateTime? createdAt;

  User({
    required this.uid,
    required this.email,
    required this.role,
    required this.fullName,
    this.createdAt,
  });

  factory User.fromMap(Map<String, dynamic> data, String uid) {
    return User(
      uid: uid,
      email: data['email'] ?? '',
      role: data['role'] ?? 'employee',
      fullName: data['fullName'] ?? '',
      createdAt: data['createdAt'] != null
          ? (data['createdAt'] as Timestamp).toDate()
          : null,
    );
  }
}
