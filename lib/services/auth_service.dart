import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  // Instance FirebaseAuth
  final FirebaseAuth _auth = FirebaseAuth.instance;

  Future<User?> signUp(String email, String password) async {
    try {
      //buat akun baru with email, pass
      UserCredential userCredential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      return userCredential.user; //mengembalikan obj user
    } on FirebaseAuthException catch (e) {
      print('Error saat registrasi: ${e.message}');
      return null;
    }
  }

  Future<User?> signIn(String email, String password) async {
    try {
      UserCredential userCredential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return userCredential.user; 
    } on FirebaseAuthException catch (e) {
      print('Error saat login: ${e.message}');
      return null;
    }
  }

  User? getCurrentUser() {
    return _auth.currentUser;
  }
}
