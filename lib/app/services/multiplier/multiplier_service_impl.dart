import '../../models/producer_model.dart';
import '../../models/production_model.dart';
import '../../repositories/multiplier/multiplier_repository.dart';
import 'multiplier_service.dart';

class MultiplierServiceImpl implements MultiplierService {
  final MultiplierRepository _multiplierRepository;

  MultiplierServiceImpl({
    required MultiplierRepository multiplierRepository,
  }) : _multiplierRepository = multiplierRepository;

  @override
  Future<void> addProducer(String userUID, ProducerModel producer) =>
      _multiplierRepository.addProducer(userUID, producer);

  @override
  Future<void> addProduction(String userUID, String producerID, String moduleID,
          ProductionModel production) =>
      _multiplierRepository.addProduction(
          userUID, producerID, moduleID, production);

  @override
  Future<void> updateProducer(
          String userUID, String producerID, ProducerModel producer) =>
      _multiplierRepository.updateProducer(userUID, producerID, producer);

  @override
  Future<void> updateProduction(String userUID, String producerID,
          String moduleID, String productionID, ProductionModel production) =>
      _multiplierRepository.updateProduction(
          userUID, producerID, moduleID, productionID, production);

  @override
  Future<void> deleteProducer(String userUID, String producerID) =>
      _multiplierRepository.deleteProducer(userUID, producerID);

  @override
  Future<void> deleteProduction(String userUID, String producerID,
          String moduleID, String productionID) =>
      _multiplierRepository.deleteProduction(
          userUID, producerID, moduleID, productionID);

  @override
  Stream<List<ProducerModel>> streamGetProducers(String userUID) =>
      _multiplierRepository.streamGetProducers(userUID);
}
