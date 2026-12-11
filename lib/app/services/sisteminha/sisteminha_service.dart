import '../../models/module_model.dart';
import '../../models/production_model.dart';
import '../../models/user_model.dart';

abstract interface class SisteminhaService {
  Future<void> addModule(
    String userUID,
    ModuleModel module,
  );

  Future<void> addProduction(
    String userUID,
    String moduleID,
    ProductionModel production,
  );

  Future<void> updateModule(
    String userUID,
    String moduleID,
    ModuleModel module,
  );

  Future<void> updateProduction(
    String userUID,
    String moduleID,
    String productionID,
    ProductionModel production,
  );

  Future<void> deleteModule(
    String userUID,
    String moduleID,
  );

  Future<void> deleteProduction(
    String userUID,
    String moduleID,
    String productionID,
  );

  Future<void> updateMultiplierStatus(
    String userUID,
    bool invitation,
    bool isMultiplier,
  );

  Stream<UserModel> streamGetUser(String userUID);

  Stream<List<ModuleModel>> streamGetModules(String userUID);
}
