// To parse this JSON data, do
//
//     final emiCalculatorModel = emiCalculatorModelFromJson(jsonString);

import 'dart:convert';

EmiCalculatorModel emiCalculatorModelFromJson(String str) => EmiCalculatorModel.fromJson(json.decode(str));

String emiCalculatorModelToJson(EmiCalculatorModel data) => json.encode(data.toJson());

class EmiCalculatorModel {
  Data? data;

  EmiCalculatorModel({
     this.data,
  });

  factory EmiCalculatorModel.fromJson(Map<String, dynamic> json) => EmiCalculatorModel(
    data: Data.fromJson(json["data"]),
  );

  Map<String, dynamic> toJson() => {
    "data": data!.toJson(),
  };
}

class Data {
  String amountOne;
  String totalPayableAmount;
  String totalEmiCharge;
  String totalPgCharge;
  String emiRate;

  Data({
    required this.amountOne,
    required this.totalPayableAmount,
    required this.totalEmiCharge,
    required this.totalPgCharge,
    required this.emiRate,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    amountOne: json["amount_one"],
    totalPayableAmount: json["total_payable_amount"],
    totalEmiCharge:json["total_emi_charge_two"] == null ? "0.0" : json["total_emi_charge_two"].toString(),
    totalPgCharge:json["total_pgw_charge"] == null ?  "0.0" : json["total_pgw_charge"].toString(),
    emiRate: json["emi_rate"],
  );

  Map<String, dynamic> toJson() => {
    "amount_one": amountOne,
    "total_payable_amount": totalPayableAmount,
    "total_emi_charge_two": totalEmiCharge,
    "total_pgw_charge": totalPgCharge,
    "emi_rate": emiRate,
  };
}
