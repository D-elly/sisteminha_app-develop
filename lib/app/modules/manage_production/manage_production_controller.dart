import 'package:firebase_auth/firebase_auth.dart';

import '../../core/notifier/default_change_notifier.dart';
import '../../models/module_model.dart';
import '../../models/production_model.dart';
import '../../services/sisteminha/sisteminha_service.dart';
import '../../core/logger/app_logger.dart';

class ManageProductionController extends DefaultChangeNotifier {
  final SisteminhaService _sisteminhaService;
  final FirebaseAuth _firebaseAuth;
  final AppLogger _logger;

  ManageProductionController({
    required SisteminhaService sisteminhaService,
    required FirebaseAuth firebaseAuth,
    required AppLogger logger,
  })  : _sisteminhaService = sisteminhaService,
        _firebaseAuth = firebaseAuth,
        _logger = logger;

  Future<void> addProduction(
      String moduleID, ProductionModel production) async {
    final userUID = _firebaseAuth.currentUser?.uid;

    if (userUID == null) {
      _logger.w("Nenhum usuário autenticado ao tentar adicionar produção");

      return;
    }

    _logger.d("Iniciando addProduction para moduleID=$moduleID");

    try {
      await _sisteminhaService.addProduction(userUID, moduleID, production);

      _logger.i("Produção adicionada com sucesso para moduleID=$moduleID");
    } catch (e, s) {
      _logger.e(
        "Erro ao adicionar produção para moduleID=$moduleID",
        error: e,
        stackTrace: s,
      );
    }
  }

  Future<void> updateProduction(
      String moduleID, String productionID, ProductionModel production) async {
    final userUID = _firebaseAuth.currentUser?.uid;

    if (userUID == null) {
      _logger.w("Nenhum usuário autenticado ao tentar atualizar produção");

      return;
    }

    _logger.d(
        "Iniciando updateProduction para moduleID=$moduleID, productionID=$productionID");

    try {
      await _sisteminhaService.updateProduction(
          userUID, moduleID, productionID, production);

      _logger.i(
          "Produção atualizada com sucesso para moduleID=$moduleID, productionID=$productionID");
    } catch (e, s) {
      _logger.e(
        "Erro ao atualizar produção para moduleID=$moduleID, productionID=$productionID",
        error: e,
        stackTrace: s,
      );
    }
  }

  Future<void> deleteProduction(String moduleID, String productionID) async {
    final userUID = _firebaseAuth.currentUser?.uid;

    if (userUID == null) {
      _logger.w("Nenhum usuário autenticado ao tentar deletar produção");

      return;
    }

    _logger.d(
        "Iniciando deleteProduction para moduleID=$moduleID, productionID=$productionID");

    try {
      await _sisteminhaService.deleteProduction(
          userUID, moduleID, productionID);

      _logger.i(
          "Produção deletada com sucesso para moduleID=$moduleID, productionID=$productionID");
    } catch (e, s) {
      _logger.e(
        "Erro ao deletar produção para moduleID=$moduleID, productionID=$productionID",
        error: e,
        stackTrace: s,
      );
    }
  }

  Future<List<String>> getNameAddedModules() async {
    final userUID = _firebaseAuth.currentUser?.uid;

    if (userUID == null) {
      _logger.w("Nenhum usuário autenticado ao tentar obter nomes de módulos");

      return [];
    }

    _logger.d("Buscando módulos para userUID=$userUID");

    try {
      final modules = await _sisteminhaService.streamGetModules(userUID).first;

      _logger.i("Módulos obtidos com sucesso: ${modules.length} módulos");

      return modules.map((module) => module.name).toList();
    } catch (e, s) {
      _logger.e("Erro ao obter nomes de módulos", error: e, stackTrace: s);

      return [];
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
