import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';

import '../../exceptions/auth_exception.dart';
import '../../models/user_model.dart';
import 'user_repository.dart';
import '../../core/logger/app_logger.dart';

class UserRepositoryImpl implements UserRepository {
  final FirebaseAuth _firebaseAuth;
  final FirebaseFirestore _firebaseFirestore;
  final FirebaseStorage _firebaseStorage;
  final AppLogger _logger;

  UserRepositoryImpl({
    required FirebaseAuth firebaseAuth,
    required FirebaseFirestore firebaseFirestore,
    required FirebaseStorage firebaseStorage,
    required AppLogger logger,
  })  : _firebaseAuth = firebaseAuth,
        _firebaseFirestore = firebaseFirestore,
        _firebaseStorage = firebaseStorage,
        _logger = logger;

  @override
  Future<User?> register(
      String email, String password, UserModel userData, XFile? image) async {
    _logger.d("Iniciando registro de usuário: email=$email");

    try {
      final userCredential = await _firebaseAuth.createUserWithEmailAndPassword(
          email: email, password: password);

      final user = userCredential.user;

      if (user != null) {
        await user.updateDisplayName(userData.name);

        final userUID = user.uid;

        final documentReference =
            _firebaseFirestore.collection('producers').doc(userUID);

        await documentReference.set(userData.toMap());

        _logger.i("Usuário criado com sucesso no Firestore: userUID=$userUID");

        if (image != null) {
          final String filePath = 'images/$userUID/${image.name}';

          final uploadTask =
              _firebaseStorage.ref().child(filePath).putFile(File(image.path));

          final snapshot = await uploadTask.whenComplete(() {});

          final String downloadUrl = await snapshot.ref.getDownloadURL();

          await documentReference.set({
            'imageUrl': downloadUrl,
          }, SetOptions(merge: true));

          await user.updatePhotoURL(downloadUrl);
          _logger.i("Imagem de perfil enviada: url=$downloadUrl");
        }
      }

      await Future.delayed(const Duration(seconds: 1));

      return user;
    } on FirebaseAuthException catch (e, s) {
      _logger.e("Erro em register", error: e, stackTrace: s);

      if (e.code == 'email-already-in-use') {
        throw AuthException(
            message: 'E-mail já utilizado, por favor escolha outro e-mail');
      } else if (e.code == 'network-request-failed') {
        throw AuthException(
            message: 'Verifique sua conexão com a internet e tente novamente');
      } else {
        throw AuthException(message: e.message ?? 'Erro ao registrar usuário');
      }
    } catch (e, s) {
      _logger.e("Erro inesperado em register", error: e, stackTrace: s);

      throw AuthException(message: 'Erro ao registrar usuário');
    }
  }

  @override
  Future<User?> login(String email, String password) async {
    _logger.d("Iniciando login: email=$email");

    try {
      final userCredential = await _firebaseAuth.signInWithEmailAndPassword(
          email: email, password: password);

      _logger.i("Login realizado com sucesso: email=$email");

      return userCredential.user;
    } on PlatformException catch (e, s) {
      _logger.e("Erro de plataforma em login", error: e, stackTrace: s);

      throw AuthException(message: e.message ?? 'Erro ao realizar login');
    } on FirebaseAuthException catch (e, s) {
      _logger.e("Erro de FirebaseAuth em login", error: e, stackTrace: s);

      if (e.code == 'invalid-credential') {
        throw AuthException(message: 'Login ou senha inválidos');
      } else if (e.code == 'network-request-failed') {
        throw AuthException(
            message: 'Verifique sua conexão com a internet e tente novamente');
      } else {
        throw AuthException(message: e.message ?? 'Erro ao realizar login');
      }
    }
  }

  @override
  Future<void> forgotPassword(String email) async {
    _logger.d("Iniciando reset de senha: email=$email");

    try {
      await _firebaseAuth.sendPasswordResetEmail(email: email);

      _logger.i("E-mail de reset enviado: email=$email");
    } on PlatformException catch (e, s) {
      _logger.e("Erro em forgotPassword", error: e, stackTrace: s);

      throw AuthException(message: 'Erro ao resetar senha');
    }
  }

  @override
  Future<void> logout() async {
    _logger.d("Efetuando logout");

    await _firebaseAuth.signOut();

    _logger.i("Logout realizado com sucesso");
  }
}
