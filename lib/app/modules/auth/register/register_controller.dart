import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/services.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:image_picker/image_picker.dart';

import '../../../core/notifier/default_change_notifier.dart';
import '../../../exceptions/auth_exception.dart';
import '../../../models/location_model.dart';
import '../../../models/sisteminha_model.dart';
import '../../../models/user_model.dart';
import '../../../services/user/user_service.dart';
import '../../../core/logger/app_logger.dart';

class RegisterController extends DefaultChangeNotifier {
  final UserService _userService;
  final AppLogger _logger;

  static String? _email;
  static String? _password;
  static String? _name;
  static String? _cpf;
  static String? _contact;
  static DateTime? _installationDate;
  static double? _totalCultivationArea;
  static LocationModel? _location;
  static XFile? _image;
  static String? _association;
  static bool? _isAssociated;
  static bool? _tanque;
  static bool? _galinheiro;
  static bool? _minhocario;
  static bool? _composteira;

  RegisterController({
    required UserService userService,
    required AppLogger logger,
  })  : _userService = userService,
        _logger = logger;

  set email(String email) => _email = email;
  set password(String password) => _password = password;
  set name(String name) => _name = name;
  set cpf(String cpf) => _cpf = cpf;
  set contact(String contact) => _contact = contact;
  set installationDate(DateTime installationDate) =>
      _installationDate = installationDate;
  set totalCultivationArea(double totalCultivationArea) =>
      _totalCultivationArea = totalCultivationArea;
  set location(LocationModel? location) => _location = location;
  set image(XFile? image) => _image = image;
  set association(String? association) => _association = association;
  set isAssociated(bool? isAssociated) => _isAssociated = isAssociated;
  set tanque(bool? tanque) => _tanque = tanque;
  set galinheiro(bool? galinheiro) => _galinheiro = galinheiro;
  set minhocario(bool minhocario) => _minhocario = minhocario;
  set composteira(bool? composteira) => _composteira = composteira;

  LocationModel? get location => _location;
  DateTime get installationDate => _installationDate!;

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

      // Não chama success(): a tela de cadastro trata isSuccess como
      // "conta criada" e navegaria para a home sem registrar o usuário.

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

  Future<void> registerUser() async {
    _logger.d("Iniciando registro de usuário: email=$_email, nome=$_name");

    try {
      showLoadingAndResetState();

      notifyListeners();

      final newSisteminha = SisteminhaModel(
        installationDate: _installationDate!,
        totalCultivationArea: _totalCultivationArea!,
        location: _location!,
        tanque: _tanque!,
        galinheiro: _galinheiro!,
        minhocario: _minhocario!,
        composteira: _composteira!,
      );

      final newUser = UserModel(
        name: _name!,
        email: _email!,
        contact: _contact!,
        cpf: _cpf!,
        sisteminha: newSisteminha,
        association: _association!,
        isAssociated: _isAssociated!,
      );

      final user = await _userService.register(
        _email!,
        _password!,
        newUser,
        _image,
      );

      if (user != null) {
        _logger.i("Usuário registrado com sucesso: userUID=${user.uid}");

        success();
      } else {
        setError('Erro ao registrar usuário');

        _logger.e("Falha ao registrar usuário: retorno nulo do service");
      }
    } on AuthException catch (e, s) {
      _logger.e(
        "Erro de autenticação ao registrar usuário",
        error: e,
        stackTrace: s,
      );

      setError(e.message);
    } catch (e, s) {
      _logger.e(
        "Erro inesperado ao registrar usuário",
        error: e,
        stackTrace: s,
      );

      setError('Erro inesperado ao registrar usuário');
    } finally {
      hideLoading();
      notifyListeners();
    }
  }
}
