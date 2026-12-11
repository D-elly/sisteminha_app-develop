import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:uuid/uuid.dart';

import '../../models/producer_model.dart';
import '../../models/production_model.dart';
import 'multiplier_repository.dart';
import '../../core/logger/app_logger.dart';

class MultiplierRepositoryImpl implements MultiplierRepository {
  final FirebaseFirestore _firebaseFirestore;
  final AppLogger _logger;

  MultiplierRepositoryImpl({
    required FirebaseFirestore firebaseFirestore,
    required AppLogger logger,
  })  : _firebaseFirestore = firebaseFirestore,
        _logger = logger;

  @override
  Future<void> addProducer(String userUID, ProducerModel producerData) async {
    _logger.d("Iniciando addProducer para ${producerData.name}");

    try {
      final documentReference =
          _firebaseFirestore.collection('producers').doc(userUID);

      final documentSnapshot = await documentReference.get();

      if (documentSnapshot.exists) {
        final uuid = Uuid();

        final producerId = uuid.v4();

        await documentReference.update({
          'producers.$producerId': producerData.toMap(),
        });

        _logger.i("Produtor adicionado com sucesso: ${producerData.name}");
      } else {
        _logger.w("Documento do usuário $userUID não existe");
      }
    } catch (e, s) {
      _logger.e(
        "Erro em addProducer: ${producerData.name}",
        error: e,
        stackTrace: s,
      );
    }
  }

  @override
  Future<void> addProduction(
    String userUID,
    String producerID,
    String moduleID,
    ProductionModel productionData,
  ) async {
    _logger.d(
        "Iniciando addProduction: producerID=$producerID, moduleID=$moduleID");

    try {
      final documentReference =
          _firebaseFirestore.collection('producers').doc(userUID);

      final documentSnapshot = await documentReference.get();

      if (!documentSnapshot.exists) {
        throw Exception(
            "Documento do usuário $userUID não existe no Firestore.");
      }

      final data = documentSnapshot.data();

      final modules =
          data?['producers']?[producerID]?['sisteminha']?['modules'];

      if (modules == null || modules[moduleID] == null) {
        await documentReference.update({
          'producers.$producerID.sisteminha.modules.$moduleID.production.0':
              productionData.toMap(),
        });

        _logger.i("Produção adicionada com ID 0 para moduleID=$moduleID");

        return;
      }

      final productionMap =
          modules[moduleID]['production'] as Map<String, dynamic>? ?? {};

      final documentIds = productionMap.keys.map(int.parse).toList()..sort();

      final newId = documentIds.isNotEmpty ? documentIds.last + 1 : 0;

      await documentReference.update({
        'producers.$producerID.sisteminha.modules.$moduleID.production.$newId':
            productionData.toMap(),
      });

      _logger.i("Produção adicionada com sucesso: newId=$newId");
    } catch (e, s) {
      _logger.e(
        "Erro em addProduction: producerID=$producerID, moduleID=$moduleID",
        error: e,
        stackTrace: s,
      );
    }
  }

  @override
  Future<void> updateProducer(
      String userUID, String producerID, ProducerModel producerData) async {
    _logger.d("Iniciando updateProducer: producerID=$producerID");

    try {
      final documentReference =
          _firebaseFirestore.collection('producers').doc(userUID);

      await documentReference.update({
        'producers.$producerID.contact': producerData.contact,
        'producers.$producerID.cpf': producerData.cpf,
        'producers.$producerID.name': producerData.name,
        'producers.$producerID.sisteminha.installationDate':
            producerData.sisteminha.installationDate.toIso8601String(),
        'producers.$producerID.sisteminha.totalCultivationArea':
            producerData.sisteminha.totalCultivationArea,
        'producers.$producerID.sisteminha.location.address':
            producerData.sisteminha.location.address,
        'producers.$producerID.sisteminha.location.latitude':
            producerData.sisteminha.location.latitude,
        'producers.$producerID.sisteminha.location.longitude':
            producerData.sisteminha.location.longitude,
        'producers.$producerID.association': producerData.association,
        'producers.$producerID.isAssociated': producerData.isAssociated,
        'producers.$producerID.sisteminha.tanque':
            producerData.sisteminha.tanque,
        'producers.$producerID.sisteminha.galinheiro':
            producerData.sisteminha.galinheiro,
        'producers.$producerID.sisteminha.minhocario':
            producerData.sisteminha.minhocario,
        'producers.$producerID.sisteminha.composteira':
            producerData.sisteminha.composteira,
      });

      _logger.i("Produtor atualizado com sucesso: producerID=$producerID");
    } catch (e, s) {
      _logger.e(
        "Erro em updateProducer: producerID=$producerID",
        error: e,
        stackTrace: s,
      );
    }
  }

  @override
  Future<void> updateProduction(
    String userUID,
    String producerID,
    String moduleID,
    String productionID,
    ProductionModel productionData,
  ) async {
    _logger.d(
        "Iniciando updateProduction: producerID=$producerID, moduleID=$moduleID, productionID=$productionID");
    try {
      final documentReference =
          _firebaseFirestore.collection('producers').doc(userUID);

      await documentReference.update({
        'producers.$producerID.sisteminha.modules.$moduleID.production.$productionID':
            productionData.toMap(),
      });

      _logger.i("Produção atualizada com sucesso: productionID=$productionID");
    } catch (e, s) {
      _logger.e(
        "Erro em updateProduction: producerID=$producerID, moduleID=$moduleID, productionID=$productionID",
        error: e,
        stackTrace: s,
      );
    }
  }

  @override
  Future<void> deleteProducer(String userUID, String producerID) async {
    _logger.d("Iniciando deleteProducer: producerID=$producerID");

    try {
      final documentReference =
          _firebaseFirestore.collection('producers').doc(userUID);

      await documentReference.update({
        'producers.$producerID': FieldValue.delete(),
      });

      _logger.i("Produtor deletado com sucesso: producerID=$producerID");
    } catch (e, s) {
      _logger.e(
        "Erro em deleteProducer: producerID=$producerID",
        error: e,
        stackTrace: s,
      );
    }
  }

  @override
  Future<void> deleteProduction(
    String userUID,
    String producerID,
    String moduleID,
    String productionID,
  ) async {
    _logger.d(
        "Iniciando deleteProduction: producerID=$producerID, moduleID=$moduleID, productionID=$productionID");
    try {
      final documentReference =
          _firebaseFirestore.collection('producers').doc(userUID);

      await documentReference.update({
        'producers.$producerID.sisteminha.modules.$moduleID.production.$productionID':
            FieldValue.delete(),
      });

      _logger.i("Produção deletada com sucesso: productionID=$productionID");
    } catch (e, s) {
      _logger.e(
        "Erro em deleteProduction: producerID=$producerID, moduleID=$moduleID, productionID=$productionID",
        error: e,
        stackTrace: s,
      );
    }
  }

  @override
  Stream<List<ProducerModel>> streamGetProducers(String userUID) {
    _logger.d("Iniciando streamGetProducers para userUID=$userUID");

    final documentReference =
        _firebaseFirestore.collection('producers').doc(userUID);

    return documentReference.snapshots().map((doc) {
      var producers = <ProducerModel>[];

      final documentData = doc.data();

      if (documentData?['producers'] != null) {
        producers = (documentData?['producers'] as Map<String, dynamic>)
            .entries
            .map((entry) {
          final producerId = entry.key;

          final producerMap = entry.value as Map<String, dynamic>;

          final producerModel = ProducerModel.fromMap(producerMap);

          producerModel.producerId = producerId;

          return producerModel;
        }).toList();
      }

      _logger.d("Stream de produtores emitida: ${producers.length} produtores");

      return producers;
    });
  }
}
