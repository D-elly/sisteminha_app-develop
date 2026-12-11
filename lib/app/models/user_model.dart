import 'dart:convert';

import 'sisteminha_model.dart';

class UserModel {
  final String name;
  final String email;
  final String contact;
  final String cpf;
  final bool isMultiplier;
  final bool hasMultiplier;
  final SisteminhaModel sisteminha;
  final String association;
  final bool isAssociated;
  final bool invitation;
  /// Pedido para virar multiplicador: null, 'pending' ou 'rejected'.
  /// Não entra em toMap: só é gravado pelo fluxo de pedido e aprovação.
  final String? multiplierRequest;

  UserModel({
    required this.name,
    required this.email,
    required this.contact,
    required this.cpf,
    this.isMultiplier = false,
    this.hasMultiplier = false,
    required this.sisteminha,
    required this.association,
    required this.isAssociated,
    this.invitation = false,
    this.multiplierRequest,
  });

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'email': email,
      'contact': contact,
      'cpf': cpf,
      'isMultiplier': isMultiplier,
      'hasMultiplier': hasMultiplier,
      'sisteminha': sisteminha.toMap(),
      'association': association,
      'isAssociated': isAssociated,
      'invitation': invitation,
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      name: map['name'] ?? '',
      email: map['email'] ?? '',
      contact: map['contact'] ?? '',
      cpf: map['cpf'] ?? '',
      isMultiplier: map['isMultiplier'] ?? false,
      hasMultiplier: map['hasMultiplier'] ?? false,
      sisteminha: SisteminhaModel.fromMap(map['sisteminha'] ?? {}),
      association: map['association'] ?? '',
      isAssociated: map['isAssociated'] ?? false,
      invitation: map['invitation'] ?? false,
      multiplierRequest: map['multiplierRequest'] as String?,
    );
  }

  String toJson() => json.encode(toMap());
}
