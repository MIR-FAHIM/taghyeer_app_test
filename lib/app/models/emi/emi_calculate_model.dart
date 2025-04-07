// To parse this JSON data, do
//
//     final emiBankCalculateModel = emiBankCalculateModelFromJson(jsonString);

import 'dart:convert';

EmiBankCalculateModel emiBankCalculateModelFromJson(String str) => EmiBankCalculateModel.fromJson(json.decode(str));

String emiBankCalculateModelToJson(EmiBankCalculateModel data) => json.encode(data.toJson());

class EmiBankCalculateModel {
  String? message;
  dynamic errors;
  Data? data;
  String? version;
  int? timestamp;

  EmiBankCalculateModel({
     this.message,
     this.errors,
     this.data,
     this.version,
     this.timestamp,
  });

  factory EmiBankCalculateModel.fromJson(Map<String, dynamic> json) => EmiBankCalculateModel(
    message: json["message"],
    errors: json["errors"],
    data: Data.fromJson(json["data"]),
    version: json["version"],
    timestamp: json["timestamp"],
  );

  Map<String, dynamic> toJson() => {
    "message": message,
    "errors": errors,
    "data": data!.toJson(),
    "version": version,
    "timestamp": timestamp,
  };
}

class Data {
  int bankId;
  int tenureId;
  String bank;
  String tenure;
  String principleAmount;
  String rate;
  String interest;
  String principleAmountMonthly;
  String interestMonthly;
  String emiMonthly;
  String totalAmount;


  Data({
    required this.bankId,
    required this.tenureId,
    required this.bank,
    required this.tenure,
    required this.principleAmount,
    required this.rate,
    required this.interest,
    required this.principleAmountMonthly,
    required this.interestMonthly,
    required this.emiMonthly,
    required this.totalAmount,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    bankId: json["bank_id"],
    tenureId: json["tenure_id"],
    bank: json["bank"],
    tenure: json["tenure"],
    principleAmount: json["principle_amount"],
    rate: json["rate"],
    interest: json["total_emi_charge_two"],
    principleAmountMonthly: json["principle_amount_monthly"],
    interestMonthly: json["interest_monthly"],
    emiMonthly: json["emi_monthly"],
    totalAmount: json["total_amount"],

  );

  Map<String, dynamic> toJson() => {
    "bank_id": bankId,
    "tenure_id": tenureId,
    "bank": bank,
    "tenure": tenure,
    "principle_amount": principleAmount,
    "rate": rate,
    "total_emi_charge_two": interest,
    "principle_amount_monthly": principleAmountMonthly,
    "interest_monthly": interestMonthly,
    "emi_monthly": emiMonthly,
    "total_amount": totalAmount,

  };
}
