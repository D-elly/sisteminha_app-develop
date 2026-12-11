import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/services.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';

import '../../core/notifier/default_change_notifier.dart';
import '../../models/location_model.dart';
import '../../models/producer_model.dart';
import '../../services/multiplier/multiplier_service.dart';
import '../../core/logger/app_logger.dart';

class ProducerManagementController extends DefaultChangeNotifier {
  final MultiplierService _multiplierService;
  final FirebaseAuth _firebaseAuth;
  final AppLogger _logger;

  static LocationModel? _location;

  ProducerManagementController({
    required MultiplierService multiplierService,
    required FirebaseAuth firebaseAuth,
    required AppLogger logger,
  })  : _multiplierService = multiplierService,
        _firebaseAuth = firebaseAuth,
        _logger = logger;

  LocationModel? get location => _location!;

  set location(LocationModel? location) {
    _location = location;
  }

  Future<void> addProducer(ProducerModel producer) async {
    final userUID = _firebaseAuth.currentUser?.uid;

    if (userUID == null) {
      _logger.w("Nenhum usuário autenticado ao tentar adicionar produtor");

      return;
    }

    _logger.d("Iniciando addProducer para ${producer.name}");

    try {
      await _multiplierService.addProducer(userUID, producer);

      _logger.i("Produtor adicionado com sucesso: ${producer.name}");
    } catch (e, s) {
      _logger.e(
        "Erro ao adicionar produtor: ${producer.name}",
        error: e,
        stackTrace: s,
      );
    }
  }

  Future<void> updateProducer(String producerID, ProducerModel producer) async {
    final userUID = _firebaseAuth.currentUser?.uid;

    if (userUID == null) {
      _logger.w("Nenhum usuário autenticado ao tentar atualizar produtor");

      return;
    }

    _logger.d("Iniciando updateProducer para producerID=$producerID");

    try {
      await _multiplierService.updateProducer(userUID, producerID, producer);

      _logger.i("Produtor atualizado com sucesso: producerID=$producerID");
    } catch (e, s) {
      _logger.e(
        "Erro ao atualizar produtor: producerID=$producerID",
        error: e,
        stackTrace: s,
      );
    }
  }

  Future<void> deleteProducer(String producerID) async {
    final userUID = _firebaseAuth.currentUser?.uid;

    if (userUID == null) {
      _logger.w("Nenhum usuário autenticado ao tentar deletar produtor");

      return;
    }

    _logger.d("Iniciando deleteProducer para producerID=$producerID");

    try {
      await _multiplierService.deleteProducer(userUID, producerID);

      _logger.i("Produtor deletado com sucesso: producerID=$producerID");
    } catch (e, s) {
      _logger.e(
        "Erro ao deletar produtor: producerID=$producerID",
        error: e,
        stackTrace: s,
      );
    }
  }

  Stream<List<ProducerModel>> streamGetProducers() {
    final userUID = _firebaseAuth.currentUser?.uid;

    if (userUID == null) {
      _logger
          .w("Nenhum usuário autenticado ao tentar obter stream de produtores");

      throw Exception("Usuário não autenticado");
    }

    _logger.d("Iniciando streamGetProducers para userUID=$userUID");

    return _multiplierService.streamGetProducers(userUID);
  }

  Future<void> myLocation() async {
    _logger.d("=== Início do processo myLocation ===");

    try {
      final connectivityResult = await Connectivity().checkConnectivity();

      _logger.d("Conectividade atual: $connectivityResult");

      if (connectivityResult.contains(ConnectivityResult.none)) {
        setError('Sem conexão com a internet. Ative a rede e tente novamente');

        _logger.w("Sem conexão com a internet detectada");

        notifyListeners();

        return;
      }

      final serviceEnable = await Geolocator.isLocationServiceEnabled();

      _logger.d("Serviço de localização habilitado: $serviceEnable");

      if (!serviceEnable) {
        setError('Serviço de localização desativado. Ative o GPS');

        _logger.w("Serviço de localização desativado");

        notifyListeners();

        return;
      }

      var locationPermission = await Geolocator.checkPermission();

      _logger.d("Permissão atual de localização: $locationPermission");

      if (locationPermission == LocationPermission.denied) {
        _logger.d("Solicitando permissão de localização ao usuário...");

        locationPermission = await Geolocator.requestPermission();

        _logger.d("Permissão após solicitação: $locationPermission");
      }

      if (locationPermission == LocationPermission.denied) {
        setError('Permissão de localização negada');

        _logger.w("Permissão de localização negada pelo usuário");

        notifyListeners();

        return;
      }

      if (locationPermission == LocationPermission.deniedForever) {
        setError(
            'Permissão de localização permanentemente negada. Vá em Configurações > Aplicativos e libere o acesso');

        _logger.w("Permissão de localização permanentemente negada");

        notifyListeners();

        return;
      }

      _logger.d("Obtendo posição atual do GPS...");

      showLoadingAndResetState();

      notifyListeners();

      final position = await Geolocator.getCurrentPosition(
        locationSettings: AndroidSettings(
          accuracy: LocationAccuracy.high,
        ),
      );

      _logger.i(
          "Posição obtida: latitude=${position.latitude}, longitude=${position.longitude}");

      _logger.d("Convertendo coordenadas em endereço (placemark)...");

      final placemark = await Geocoding().placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );

      final place = placemark.first;

      final address =
          '${place.thoroughfare ?? ''} ${place.subThoroughfare ?? ''}';

      _location = LocationModel(
        address: address,
        latitude: position.latitude,
        longitude: position.longitude,
      );

      _logger.i("Endereço obtido com sucesso: $address");

      success();

      _logger.d("=== Processo myLocation concluído com sucesso ===");
    } on PlatformException catch (e) {
      setError('Erro ao acessar GPS: ${e.message}');

      _logger.e("PlatformException ao acessar GPS", error: e);
    } catch (e, s) {
      setError('Erro inesperado: $e');

      _logger.e("Erro inesperado ao obter localização",
          error: e, stackTrace: s);
    } finally {
      hideLoading();
      notifyListeners();
    }
  }
}
