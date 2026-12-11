import 'dart:convert';

import 'location_model.dart';
import 'module_model.dart';

class SisteminhaModel {
  final DateTime installationDate;
  final double totalCultivationArea;
  final LocationModel location;
  final List<ModuleModel>? modules;
  final bool tanque;
  final bool galinheiro;
  final bool minhocario;
  final bool composteira;

  SisteminhaModel({
    required this.installationDate,
    required this.totalCultivationArea,
    required this.location,
    this.modules,
    required this.tanque,
    required this.galinheiro,
    required this.minhocario,
    required this.composteira,
  });

  Map<String, dynamic> toMap() {
    return {
      'installationDate': installationDate.toIso8601String(),
      'totalCultivationArea': totalCultivationArea,
      'location': location.toMap(),
      'tanque': tanque,
      'galinheiro': galinheiro,
      'minhocario': minhocario,
      'composteira': composteira,
    };
  }

  factory SisteminhaModel.fromMap(Map<String, dynamic> map) {
    return SisteminhaModel(
      installationDate:
          DateTime.tryParse(map['installationDate'] as String? ?? '') ??
              DateTime.now(),
      totalCultivationArea: map['totalCultivationArea']?.toDouble() ?? 0.0,
      location: LocationModel.fromMap(map['location'] ?? {}),
      modules: map['modules'] != null
          ? (map['modules'] as Map<String, dynamic>).entries.map((entry) {
              final moduleMap = entry.value as Map<String, dynamic>;
              final module = ModuleModel.fromMap(moduleMap);
              module.name = entry.key;
              return module;
            }).toList()
          : null,
      tanque: map['tanque'] ?? false,
      galinheiro: map['galinheiro'] ?? false,
      minhocario: map['minhocario'] ?? false,
      composteira: map['composteira'] ?? false,
    );
  }

  String toJson() => json.encode(toMap());
}
