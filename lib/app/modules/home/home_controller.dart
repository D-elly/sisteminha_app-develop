import 'package:firebase_auth/firebase_auth.dart';

import '../../core/notifier/default_change_notifier.dart';
import '../../models/user_model.dart';
import '../../services/sisteminha/sisteminha_service.dart';
import '../../core/logger/app_logger.dart';

class HomeController extends DefaultChangeNotifier {
  final SisteminhaService _sisteminhaService;
  final FirebaseAuth _firebaseAuth;
  final AppLogger _logger;

  HomeController({
    required SisteminhaService sisteminhaService,
    required FirebaseAuth firebaseAuth,
    required AppLogger logger,
  })  : _sisteminhaService = sisteminhaService,
        _firebaseAuth = firebaseAuth,
        _logger = logger;

  Future<void> updateMultiplierStatus(
      bool invitation, bool isMultiplier) async {
    final userUID = _firebaseAuth.currentUser?.uid;

    if (userUID == null) {
      _logger.w("Nenhum usuário autenticado ao tentar atualizar multiplier");

      return;
    }

    _logger.d("Iniciando updateMultiplierStatus");

    try {
      await _sisteminhaService.updateMultiplierStatus(
        userUID,
        invitation,
        isMultiplier,
      );

      _logger.i("updateMultiplierStatus concluído com sucesso");
    } catch (e, s) {
      _logger.e(
        "Erro ao atualizar status de multiplier",
        error: e,
        stackTrace: s,
      );
    }
  }

  Stream<UserModel> streamGetUser() {
    final userUID = _firebaseAuth.currentUser?.uid;

    if (userUID == null) {
      _logger.w("Nenhum usuário autenticado ao tentar obter stream de usuário");

      throw Exception("Usuário não autenticado");
    }

    _logger.d("Iniciando streamGetUser para userUID=$userUID");

    return _sisteminhaService.streamGetUser(userUID);
  }

  void logUserStatus() {
    final userUID = _firebaseAuth.currentUser?.uid;

    if (userUID == null) {
      _logger.w("Nenhum usuário autenticado para logUserStatus");

      return;
    }

    _logger
        .d("Iniciando logUserStatus via streamGetUser para userUID=$userUID");

    _sisteminhaService.streamGetUser(userUID).listen(
      (user) {
        _logger.i("Dados do usuário obtidos via stream");
        _logger.d("Detalhes do usuário: ${user.toJson()}");
      },
      onError: (e, s) {
        _logger.e(
          "Erro ao obter dados do usuário via stream",
          error: e,
          stackTrace: s,
        );
      },
    );
  }
}
