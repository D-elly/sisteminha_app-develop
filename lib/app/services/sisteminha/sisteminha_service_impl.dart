import '../../models/module_model.dart';
import '../../models/production_model.dart';
import '../../models/user_model.dart';
import '../../repositories/sisteminha/sisteminha_repository.dart';
import 'sisteminha_service.dart';

class SisteminhaServiceImpl implements SisteminhaService {
  final SisteminhaRepository _sisteminhaRepository;

  SisteminhaServiceImpl({
    required SisteminhaRepository sisteminhaRepository,
  }) : _sisteminhaRepository = sisteminhaRepository;

  @override
  Future<void> addModule(String userUID, ModuleModel module) =>
      _sisteminhaRepository.addModule(userUID, module);

  @override
  Future<void> addProduction(
          String userUID, String moduleID, ProductionModel production) =>
      _sisteminhaRepository.addProduction(userUID, moduleID, production);

  @override
  Future<void> updateModule(
          String userUID, String moduleID, ModuleModel module) =>
      _sisteminhaRepository.updateModule(userUID, moduleID, module);

  @override
  Future<void> updateProduction(String userUID, String moduleID,
          String productionID, ProductionModel production) =>
      _sisteminhaRepository.updateProduction(
          userUID, moduleID, productionID, production);

  @override
  Future<void> deleteModule(String userUID, String moduleID) =>
      _sisteminhaRepository.deleteModule(userUID, moduleID);

  @override
  Future<void> deleteProduction(
          String userUID, String moduleID, String productionID) =>
      _sisteminhaRepository.deleteProduction(userUID, moduleID, productionID);

  @override
  Future<void> updateMultiplierStatus(
          String userUID, bool invitation, bool isMultiplier) =>
      _sisteminhaRepository.updateMultiplierStatus(
          userUID, invitation, isMultiplier);

  @override
  Stream<UserModel> streamGetUser(String userUID) =>
      _sisteminhaRepository.streamGetUser(userUID);

  @override
  Stream<List<ModuleModel>> streamGetModules(String userUID) {
    final userData = _sisteminhaRepository.streamGetUser(userUID);

    return userData.map((doc) => doc.sisteminha.modules ?? []);
  }
}
