import 'package:firebase_auth/firebase_auth.dart' as firebase_auth;
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/user.dart';

class AuthService {
  final firebase_auth.FirebaseAuth _auth = firebase_auth.FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<void> registerUser({
    required String email,
    required String password,
    required String fullName,
  }) async {
    try {
      firebase_auth.UserCredential userCredential = await _auth
          .createUserWithEmailAndPassword(email: email, password: password);
      String uid = userCredential.user!.uid;
      await _firestore.collection('users').doc(uid).set({
        'uid': uid,
        'fullName': fullName,
        'email': email,
        'role': 'employee',
        'createdAt': FieldValue.serverTimestamp(),
      });
    } on firebase_auth.FirebaseAuthException catch (e) {
      throw Exception(_getAuthErrorMessage(e));
    } catch (e) {
      throw Exception('An unexpected error occurred: ${e.toString()}');
    }
  }

  Future<User> loginUser({
    required String email,
    required String password,
  }) async {
    print('Attempting login for email: $email');
    try {
      firebase_auth.UserCredential userCredential = await _auth
          .signInWithEmailAndPassword(email: email, password: password);
      String uid = userCredential.user!.uid;
      print('Sign in successful, uid: $uid');
      DocumentSnapshot userDoc = await _firestore
          .collection('users')
          .doc(uid)
          .get();
      print('User doc exists: ${userDoc.exists}');
      if (userDoc.exists) {
        return User.fromMap(userDoc.data() as Map<String, dynamic>, uid);
      } else {
        throw Exception('User data not found.');
      }
    } on firebase_auth.FirebaseAuthException catch (e) {
      print('FirebaseAuthException: ${e.code} - ${e.message}');
      throw Exception(_getAuthErrorMessage(e));
    } catch (e) {
      print('Other exception: $e');
      throw Exception('An unexpected error occurred: ${e.toString()}');
    }
  }

  Future<void> logoutUser() async {
    await _auth.signOut();
  }

  Future<User?> getCurrentUser() async {
    final currentUser = _auth.currentUser;
    if (currentUser != null) {
      final userDoc = await _firestore
          .collection('users')
          .doc(currentUser.uid)
          .get();
      if (userDoc.exists) {
        return User.fromMap(
          userDoc.data() as Map<String, dynamic>,
          currentUser.uid,
        );
      }
    }
    return null;
  }

  String _getAuthErrorMessage(firebase_auth.FirebaseAuthException e) {
    switch (e.code) {
      case 'user-not-found':
        return 'No user found for that email.';
      case 'wrong-password':
        return 'Wrong password provided for that user.';
      case 'invalid-email':
        return 'The email address is not valid.';
      case 'user-disabled':
        return 'This user has been disabled.';
      case 'too-many-requests':
        return 'Too many requests. Try again later.';
      case 'invalid-credential':
        return 'Invalid credentials provided.';
      case 'operation-not-allowed':
        return 'This sign-in method is disabled.';
      case 'weak-password':
        return 'The password is too weak.';
      case 'email-already-exists':
        return 'The email address is already in use by another account.';
      case 'unknown':
        return 'Authentication failed. Please check your email and password.';
      case 'unknown-error':
        return 'Invalid email or password. Please check your credentials.';
      default:
        return 'An error occurred: ${e.code}. Please try again.';
    }
  }
}
