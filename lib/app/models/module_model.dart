import 'dart:convert';

import 'production_model.dart';

class ModuleModel {
  String name;
  int amount;
  List<ProductionModel>? productions;
  String? observation;

  ModuleModel({
    required this.name,
    required this.amount,
    this.productions,
    this.observation,
  });

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'amount': amount,
      'observation': observation,
    };
  }

  factory ModuleModel.fromMap(Map<String, dynamic> map) {
    return ModuleModel(
        name: map['name'] ?? '',
        amount: map['amount'] ?? 0,
        observation: map['observation'] ?? '',
        productions: map['production'] != null
            ? (map['production'] as Map<String, dynamic>).entries.map((entry) {
                final productionMap = entry.value as Map<String, dynamic>;
                final production = ProductionModel.fromMap(productionMap);
                production.productionID = entry.key;
                return production;
              }).toList()
            : null);
  }

  String toJson() => json.encode(toMap());
}
