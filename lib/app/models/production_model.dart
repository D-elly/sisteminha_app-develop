import 'dart:convert';

class ProductionModel {
  String? productionID;
  DateTime? startDate;
  DateTime? endDate;
  int amount;
  String? observation;

  ProductionModel({
    required this.startDate,
    required this.endDate,
    required this.amount,
    this.observation,
  });

  Map<String, dynamic> toMap() {
    return {
      'startDate': startDate?.toIso8601String(),
      'endDate': endDate?.toIso8601String(),
      'amount': amount,
      'observation': observation,
    };
  }

  factory ProductionModel.fromMap(Map<String, dynamic> map) {
    return ProductionModel(
      startDate:
          map['startDate'] != null ? DateTime.parse(map['startDate']) : null,
      endDate: map['endDate'] != null ? DateTime.parse(map['endDate']) : null,
      amount: map['amount'] ?? 0,
      observation: map['observation'] ?? '',
    );
  }

  String toJson() => json.encode(toMap());
}
