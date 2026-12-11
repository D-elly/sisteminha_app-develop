import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../../services/user/user_service.dart';
import '../navigator/sisteminha_app_navigator.dart';
import '../logger/app_logger.dart';

class SisteminhaAppAuthProvider extends ChangeNotifier {
  final FirebaseAuth _firebaseAuth;
  final UserService _userService;
  final FirebaseFirestore _firebaseFirestore;
  final AppLogger _logger;

  SisteminhaAppAuthProvider({
    required FirebaseAuth firebaseAuth,
    required UserService userService,
    required FirebaseFirestore firebaseFirestore,
    required AppLogger logger,
  })  : _firebaseAuth = firebaseAuth,
        _userService = userService,
        _firebaseFirestore = firebaseFirestore,
        _logger = logger;

  Future<void> logout() async {
    _logger.d("Efetuando logout do usuário atual...");

    await _userService.logout();

    _logger.i("Logout concluído com sucesso.");
  }

  User? get user => _firebaseAuth.currentUser;

  void loadListener() {
    _logger.d("Iniciando listener de autenticação...");

    _firebaseAuth.userChanges().listen((user) {
      _logger.d("Alteração detectada em userChanges: ${user?.uid}");

      notifyListeners();
    });

    _firebaseAuth.idTokenChanges().listen((user) async {
      if (user != null) {
        _logger.d("Token alterado. UID do usuário: ${user.uid}");

        try {
          final documentSnapshot = await _firebaseFirestore
              .collection('producers')
              .doc(user.uid)
              .get();

          // Durante o cadastro a conta já existe, mas o perfil ainda está
          // sendo gravado: a tela de cadastro navega quando terminar, e
          // mostra o erro se a gravação falhar.
          if (!documentSnapshot.exists && _userService.registering) {
            _logger.d("Cadastro em andamento; aguardando a tela de cadastro.");

            return;
          }

          final isMultiplierDoc =
              documentSnapshot.data()?['isMultiplier'] ?? false;

          if (isMultiplierDoc) {
            _logger.i("Usuário ${user.uid} identificado como multiplicador.");

            SisteminhaAppNavigator.to.pushNamedAndRemoveUntil(
              '/bottom_navigator_bar_for_multiplier',
              (route) => false,
            );
          } else {
            _logger.i("Usuário ${user.uid} identificado como produtor.");

            SisteminhaAppNavigator.to.pushNamedAndRemoveUntil(
              '/bottom_navigator_bar_for_producer',
              (route) => false,
            );
          }
        } catch (e, s) {
          _logger.e(
            "Erro ao carregar informações do usuário ${user.uid}",
            error: e,
            stackTrace: s,
          );
        }
      } else {
        _logger.w("Usuário não autenticado. Redirecionando para login.");

        SisteminhaAppNavigator.to.pushNamedAndRemoveUntil(
          '/',
          (route) => false,
        );
      }
    });
  }
}
