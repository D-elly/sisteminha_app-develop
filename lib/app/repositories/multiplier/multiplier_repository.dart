import '../../models/producer_model.dart';
import '../../models/production_model.dart';

abstract interface class MultiplierRepository {
  Future<void> addProducer(
    String userUID,
    ProducerModel producer,
  );

  Future<void> addProduction(
    String userUID,
    String producerID,
    String moduleID,
    ProductionModel production,
  );

  Future<void> updateProducer(
    String userUID,
    String producerID,
    ProducerModel producer,
  );

  Future<void> updateProduction(
    String userUID,
    String producerID,
    String moduleID,
    String productionID,
    ProductionModel production,
  );

  Future<void> deleteProducer(
    String userUID,
    String producerID,
  );

  Future<void> deleteProduction(
    String userUID,
    String producerID,
    String moduleID,
    String productionID,
  );

  Stream<List<ProducerModel>> streamGetProducers(String userUID);
}
