import 'package:firebase_auth/firebase_auth.dart';
import 'package:image_picker/image_picker.dart';

import '../../models/user_model.dart';

abstract interface class UserRepository {
  /// Verdadeiro enquanto um cadastro grava o perfil no Firestore.
  bool get registering;

  Future<User?> register(
    String email,
    String password,
    UserModel user,
    XFile? image,
  );

  Future<User?> login(
    String email,
    String password,
  );

  Future<void> logout();

  Future<void> forgotPassword(String email);
}
