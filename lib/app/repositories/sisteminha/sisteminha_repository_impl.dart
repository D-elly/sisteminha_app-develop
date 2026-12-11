import 'package:cloud_firestore/cloud_firestore.dart';

import '../../models/module_model.dart';
import '../../models/production_model.dart';
import '../../models/user_model.dart';
import 'sisteminha_repository.dart';
import '../../core/logger/app_logger.dart';

class SisteminhaRepositoryImpl implements SisteminhaRepository {
  final FirebaseFirestore _firebaseFirestore;
  final AppLogger _logger;

  SisteminhaRepositoryImpl({
    required FirebaseFirestore firebaseFirestore,
    required AppLogger logger,
  })  : _firebaseFirestore = firebaseFirestore,
        _logger = logger;

  @override
  Future<void> addModule(String userUID, ModuleModel moduleData) async {
    _logger.d("Iniciando addModule: module=${moduleData.name}");

    try {
      final documentReference =
          _firebaseFirestore.collection('producers').doc(userUID);

      final documentSnapshot = await documentReference.get();

      if (documentSnapshot.exists) {
        final sisteminha = documentSnapshot.data()?['sisteminha'];

        if (sisteminha != null) {
          final modules = sisteminha['modules'];

          if (modules != null && modules.containsKey(moduleData.name)) {
            int currentAmount = modules[moduleData.name]['amount'];

            moduleData.amount = currentAmount + moduleData.amount;

            if (moduleData.observation == null ||
                moduleData.observation!.isEmpty) {
              moduleData.observation = modules[moduleData.name]['observation'];
            }

            await documentReference.update({
              'sisteminha.modules.${moduleData.name}.amount': moduleData.amount,
              'sisteminha.modules.${moduleData.name}.observation':
                  moduleData.observation,
            });

            _logger.i(
                "Módulo atualizado: ${moduleData.name}, amount=${moduleData.amount}");
          } else {
            await documentReference.update({
              'sisteminha.modules.${moduleData.name}': moduleData.toMap(),
            });

            _logger.i("Módulo adicionado: ${moduleData.name}");
          }
        }
      }
    } catch (e, s) {
      _logger.e(
        "Erro em addModule: ${moduleData.name}",
        error: e,
        stackTrace: s,
      );
    }
  }

  @override
  Future<void> addProduction(
      String userUID, String moduleID, ProductionModel productionData) async {
    _logger.d("Iniciando addProduction: moduleID=$moduleID");

    try {
      final documentReference =
          _firebaseFirestore.collection('producers').doc(userUID);

      final documentSnapshot = await documentReference.get();

      if (documentSnapshot.exists) {
        final documentData = documentSnapshot.data()?['sisteminha']['modules']
                [moduleID]['production'] ??
            {};

        final documentIds =
            documentData.entries.map((entry) => int.parse(entry.key)).toList();

        final id = documentIds.isNotEmpty ? documentIds.last + 1 : 0;

        await documentReference.update({
          'sisteminha.modules.$moduleID.production.$id': productionData.toMap(),
        });

        _logger.i("Produção adicionada ao módulo $moduleID com ID $id");
      }
    } catch (e, s) {
      _logger.e(
        "Erro em addProduction: moduleID=$moduleID",
        error: e,
        stackTrace: s,
      );
    }
  }

  @override
  Future<void> updateModule(
      String userUID, String moduleID, ModuleModel moduleData) async {
    _logger.d("Iniciando updateModule: moduleID=$moduleID");

    try {
      final documentReference =
          _firebaseFirestore.collection('producers').doc(userUID);

      await documentReference.update({
        'sisteminha.modules.$moduleID.amount': moduleData.amount,
        'sisteminha.modules.$moduleID.observation': moduleData.observation,
      });

      _logger.i(
          "Módulo atualizado: moduleID=$moduleID, amount=${moduleData.amount}");
    } catch (e, s) {
      _logger.e(
        "Erro em updateModule: moduleID=$moduleID",
        error: e,
        stackTrace: s,
      );
    }
  }

  @override
  Future<void> updateProduction(String userUID, String moduleID,
      String productionID, ProductionModel productionData) async {
    _logger.d(
        "Iniciando updateProduction: moduleID=$moduleID, productionID=$productionID");

    try {
      final documentReference =
          _firebaseFirestore.collection('producers').doc(userUID);

      await documentReference.update({
        'sisteminha.modules.$moduleID.production.$productionID':
            productionData.toMap(),
      });

      _logger.i("Produção atualizada: productionID=$productionID");
    } catch (e, s) {
      _logger.e(
        "Erro em updateProduction: moduleID=$moduleID, productionID=$productionID",
        error: e,
        stackTrace: s,
      );
    }
  }

  @override
  Future<void> deleteModule(String userUID, String moduleID) async {
    _logger.d("Iniciando deleteModule: moduleID=$moduleID");

    try {
      final documentReference =
          _firebaseFirestore.collection('producers').doc(userUID);

      await documentReference.update({
        'sisteminha.modules.$moduleID': FieldValue.delete(),
      });

      _logger.i("Módulo deletado: moduleID=$moduleID");
    } catch (e, s) {
      _logger.e(
        "Erro em deleteModule: moduleID=$moduleID",
        error: e,
        stackTrace: s,
      );
    }
  }

  @override
  Future<void> deleteProduction(
      String userUID, String moduleID, String productionID) async {
    _logger.d(
        "Iniciando deleteProduction: moduleID=$moduleID, productionID=$productionID");

    try {
      final documentReference =
          _firebaseFirestore.collection('producers').doc(userUID);

      await documentReference.update({
        'sisteminha.modules.$moduleID.production.$productionID':
            FieldValue.delete(),
      });

      _logger.i("Produção deletada: productionID=$productionID");
    } catch (e, s) {
      _logger.e(
        "Erro em deleteProduction: moduleID=$moduleID, productionID=$productionID",
        error: e,
        stackTrace: s,
      );
    }
  }

  @override
  Future<void> updateMultiplierStatus(
      String userUID, bool invitation, bool isMultiplier) async {
    _logger.d(
        "Atualizando multiplier status: invitation=$invitation, isMultiplier=$isMultiplier");

    try {
      final documentReference =
          _firebaseFirestore.collection('producers').doc(userUID);

      await documentReference.update({
        'invitation': invitation,
        'isMultiplier': isMultiplier,
      });

      _logger.i("Multiplier status atualizado com sucesso");
    } catch (e, s) {
      _logger.e("Erro ao atualizar multiplier status", error: e, stackTrace: s);
    }
  }

  @override
  Stream<UserModel> streamGetUser(String userUID) {
    _logger.d("Iniciando streamGetUser: userUID=$userUID");

    final documentReference =
        _firebaseFirestore.collection('producers').doc(userUID);

    return documentReference
        .snapshots()
        .map((doc) => UserModel.fromMap(doc.data() ?? {}));
  }
}
