import 'package:firebase_auth/firebase_auth.dart';
import '../services/firebase_providers.dart';

class AuthRepository {
  Stream<User?> authState() => auth.authStateChanges();

  Future<UserCredential> signIn(String email, String password) =>
      auth.signInWithEmailAndPassword(email: email, password: password);

  Future<UserCredential> signUp(String email, String password) =>
      auth.createUserWithEmailAndPassword(email: email, password: password);

  Future<void> signOut() => auth.signOut();
}
