// To parse this JSON data, do
//
//     final tenureCalculatorModel = tenureCalculatorModelFromJson(jsonString);

import 'dart:convert';

TenureCalculatorModel tenureCalculatorModelFromJson(String str) => TenureCalculatorModel.fromJson(json.decode(str));

String tenureCalculatorModelToJson(TenureCalculatorModel data) => json.encode(data.toJson());

class TenureCalculatorModel {
  List<DatumTenureCal> data;
  int check;

  TenureCalculatorModel({
    required this.data,
    required this.check,
  });

  factory TenureCalculatorModel.fromJson(Map<String, dynamic> json) => TenureCalculatorModel(
    data: List<DatumTenureCal>.from(json["data"].map((x) => DatumTenureCal.fromJson(x))),
    check: json["check"],
  );

  Map<String, dynamic> toJson() => {
    "data": List<dynamic>.from(data.map((x) => x.toJson())),
    "check": check,
  };
}

class DatumTenureCal {
  int id;
  int bankId;
  int tenureId;
  String rate;
  String rateBank;
  int totalCharge;
  int paystationCharge;
  int tenure;

  DatumTenureCal({
    required this.id,
    required this.bankId,
    required this.tenureId,
    required this.rate,
    required this.rateBank,
    required this.totalCharge,
    required this.paystationCharge,
    required this.tenure,
  });

  factory DatumTenureCal.fromJson(Map<String, dynamic> json) => DatumTenureCal(
    id: json["id"],
    bankId: json["bank_id"],
    tenureId: json["tenure_id"],
    rate: json["rate"],
    rateBank: json["rate_bank"],
    totalCharge: json["total_charge"],
    paystationCharge: json["paystation_charge"],
    tenure: json["tenure"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "bank_id": bankId,
    "tenure_id": tenureId,
    "rate": rate,
    "rate_bank": rateBank,
    "total_charge": totalCharge,
    "paystation_charge": paystationCharge,
    "tenure": tenure,
  };
}
