import 'dart:convert';

import 'sisteminha_model.dart';

class ProducerModel {
  String? producerId;
  final String name;
  final String contact;
  final String cpf;
  final DateTime? dateAdded;
  SisteminhaModel sisteminha;
  final String association;
  final bool isAssociated;

  ProducerModel({
    required this.name,
    required this.contact,
    required this.cpf,
    required this.dateAdded,
    required this.sisteminha,
    required this.association,
    required this.isAssociated,
  });

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'contact': contact,
      'cpf': cpf,
      'dateAdded': dateAdded?.toIso8601String(),
      'sisteminha': sisteminha.toMap(),
      'association': association,
      'isAssociated': isAssociated,
    };
  }

  factory ProducerModel.fromMap(Map<String, dynamic> map) {
    return ProducerModel(
      name: map['name'] ?? '',
      contact: map['contact'] ?? '',
      cpf: map['cpf'] ?? '',
      dateAdded:
          map['dateAdded'] != null ? DateTime.parse(map['dateAdded']) : null,
      sisteminha: SisteminhaModel.fromMap(map['sisteminha'] ?? {}),
      association: map['association'] ?? '',
      isAssociated: map['isAssociated'] ?? false,
    );
  }

  String toJson() => json.encode(toMap());
}
