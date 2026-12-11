import 'package:firebase_auth/firebase_auth.dart';

import '../../core/notifier/default_change_notifier.dart';
import '../../models/producer_model.dart';
import '../../models/production_model.dart';
import '../../services/multiplier/multiplier_service.dart';
import '../../services/sisteminha/sisteminha_service.dart';
import '../../core/logger/app_logger.dart';

class ManageProducersProductionController extends DefaultChangeNotifier {
  final SisteminhaService _sisteminhaService;
  final MultiplierService _multiplierService;
  final FirebaseAuth _firebaseAuth;
  final AppLogger _logger;

  ManageProducersProductionController({
    required SisteminhaService sisteminhaService,
    required MultiplierService multiplierService,
    required FirebaseAuth firebaseAuth,
    required AppLogger logger,
  })  : _sisteminhaService = sisteminhaService,
        _multiplierService = multiplierService,
        _firebaseAuth = firebaseAuth,
        _logger = logger;

  Future<Map<String, List<Object>>> getNameAddedProducersAndModules() async {
    final userUID = _firebaseAuth.currentUser?.uid;

    if (userUID == null) {
      _logger.w("Nenhum usuário autenticado ao obter produtores e módulos");

      return {'listNameProducers': [], 'listNameModules': []};
    }

    _logger.d("Buscando produtores e módulos para userUID=$userUID");

    try {
      final producers =
          await _multiplierService.streamGetProducers(userUID).first;

      final modules = await _sisteminhaService.streamGetModules(userUID).first;

      final listNameProducers = producers
          .map((producer) =>
              {'name': producer.name, 'producerId': producer.producerId!})
          .toList();

      final listNameModules = modules.map((module) => module.name).toList();

      _logger.i(
          "Produtores e módulos obtidos com sucesso: ${listNameProducers.length} produtores, ${listNameModules.length} módulos");

      return {
        'listNameProducers': listNameProducers,
        'listNameModules': listNameModules,
      };
    } catch (e, s) {
      _logger.e(
        "Erro ao obter produtores e módulos",
        error: e,
        stackTrace: s,
      );

      return {'listNameProducers': [], 'listNameModules': []};
    }
  }

  Future<void> addProduction(
      String producerID, String moduleID, ProductionModel production) async {
    final userUID = _firebaseAuth.currentUser?.uid;

    if (userUID == null) {
      _logger.w("Nenhum usuário autenticado ao tentar adicionar produção");

      return;
    }

    _logger.d(
        "Iniciando addProduction para producerID=$producerID, moduleID=$moduleID");

    try {
      await _multiplierService.addProduction(
        userUID,
        producerID,
        moduleID,
        production,
      );
      _logger.i(
          "Produção adicionada com sucesso para producerID=$producerID, moduleID=$moduleID");
    } catch (e, s) {
      _logger.e(
        "Erro ao adicionar produção para producerID=$producerID, moduleID=$moduleID",
        error: e,
        stackTrace: s,
      );
    }
  }

  Future<void> updateProduction(String producerID, String moduleID,
      String productionID, ProductionModel production) async {
    final userUID = _firebaseAuth.currentUser?.uid;

    if (userUID == null) {
      _logger.w("Nenhum usuário autenticado ao tentar atualizar produção");

      return;
    }

    _logger.d(
        "Iniciando updateProduction para producerID=$producerID, moduleID=$moduleID, productionID=$productionID");

    try {
      await _multiplierService.updateProduction(
        userUID,
        producerID,
        moduleID,
        productionID,
        production,
      );
      _logger.i(
          "Produção atualizada com sucesso para producerID=$producerID, moduleID=$moduleID, productionID=$productionID");
    } catch (e, s) {
      _logger.e(
        "Erro ao atualizar produção para producerID=$producerID, moduleID=$moduleID, productionID=$productionID",
        error: e,
        stackTrace: s,
      );
    }
  }

  Future<void> deleteProduction(
      String producerID, String moduleID, String productionID) async {
    final userUID = _firebaseAuth.currentUser?.uid;

    if (userUID == null) {
      _logger.w("Nenhum usuário autenticado ao tentar deletar produção");

      return;
    }

    _logger.d(
        "Iniciando deleteProduction para producerID=$producerID, moduleID=$moduleID, productionID=$productionID");

    try {
      await _multiplierService.deleteProduction(
        userUID,
        producerID,
        moduleID,
        productionID,
      );
      _logger.i(
          "Produção deletada com sucesso para producerID=$producerID, moduleID=$moduleID, productionID=$productionID");
    } catch (e, s) {
      _logger.e(
        "Erro ao deletar produção para producerID=$producerID, moduleID=$moduleID, productionID=$productionID",
        error: e,
        stackTrace: s,
      );
    }
  }

  List<ProducerModel>? getProductions(List<ProducerModel>? producers) {
    return producers?.where((producer) {
      final modules = producer.sisteminha.modules;

      if (modules != null && modules.isNotEmpty) {
        final productions = modules.first.productions;
        return productions != null && productions.isNotEmpty;
      }

      return false;
    }).toList();
  }

  Stream<List<ProducerModel>?> streamProducersProduction() {
    final userUID = _firebaseAuth.currentUser?.uid;

    if (userUID == null) {
      _logger
          .w("Nenhum usuário autenticado ao tentar obter stream de produtores");

      throw Exception("Usuário não autenticado");
    }

    _logger.d("Iniciando streamProducersProduction para userUID=$userUID");

    final producers = _multiplierService.streamGetProducers(userUID);

    return producers.map((producers) => getProductions(producers));
  }
}
