import 'package:firebase_auth/firebase_auth.dart';

import '../../../core/notifier/default_change_notifier.dart';
import '../../../models/module_model.dart';
import '../../../services/sisteminha/sisteminha_service.dart';
import '../../../core/logger/app_logger.dart';

class HomeModulesController extends DefaultChangeNotifier {
  final SisteminhaService _sisteminhaService;
  final FirebaseAuth _firebaseAuth;
  final AppLogger _logger;

  HomeModulesController({
    required SisteminhaService sisteminhaService,
    required FirebaseAuth firebaseAuth,
    required AppLogger logger,
  })  : _sisteminhaService = sisteminhaService,
        _firebaseAuth = firebaseAuth,
        _logger = logger;

  Future<void> addModule(ModuleModel module) async {
    final userUID = _firebaseAuth.currentUser?.uid;

    if (userUID == null) {
      _logger.w("Nenhum usuário autenticado ao tentar adicionar módulo");

      return;
    }

    _logger.d("Iniciando addModule para módulo: ${module.toJson()}");

    try {
      await _sisteminhaService.addModule(userUID, module);

      _logger.i("Módulo adicionado com sucesso: ${module.toJson()}");
    } catch (e, s) {
      _logger.e("Erro ao adicionar módulo", error: e, stackTrace: s);
    }
  }

  Future<void> updateModule(String moduleID, ModuleModel module) async {
    final userUID = _firebaseAuth.currentUser?.uid;

    if (userUID == null) {
      _logger.w("Nenhum usuário autenticado ao tentar atualizar módulo");
      return;
    }

    _logger.d("Iniciando updateModule para móduloID: $moduleID");

    try {
      await _sisteminhaService.updateModule(userUID, moduleID, module);

      _logger.i("Módulo atualizado com sucesso: $moduleID");
    } catch (e, s) {
      _logger.e("Erro ao atualizar módulo: $moduleID", error: e, stackTrace: s);
    }
  }

  Future<void> deleteModule(String moduleID) async {
    final userUID = _firebaseAuth.currentUser?.uid;

    if (userUID == null) {
      _logger.w("Nenhum usuário autenticado ao tentar deletar módulo");
      return;
    }

    _logger.d("Iniciando deleteModule para móduloID: $moduleID");

    try {
      await _sisteminhaService.deleteModule(userUID, moduleID);

      _logger.i("Módulo deletado com sucesso: $moduleID");
    } catch (e, s) {
      _logger.e("Erro ao deletar módulo: $moduleID", error: e, stackTrace: s);
    }
  }

  Stream<List<ModuleModel>> streamGetModules() {
    final userUID = _firebaseAuth.currentUser?.uid;

    if (userUID == null) {
      _logger.w("Nenhum usuário autenticado ao tentar obter stream de módulos");

      throw Exception("Usuário não autenticado");
    }

    _logger.d("Iniciando streamGetModules para userUID=$userUID");

    return _sisteminhaService.streamGetModules(userUID);
  }
}
