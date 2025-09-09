import 'package:firebase_auth/firebase_auth.dart';
import '../data/auth_repository.dart';

class AuthController {
  final _repo = AuthRepository();

  Stream<User?> authState() => _repo.authState();

  Future<void> signIn(String email, String password) =>
      _repo.signIn(email, password);

  Future<void> signUp(String email, String password) =>
      _repo.signUp(email, password);

  Future<void> signOut() => _repo.signOut();
}
