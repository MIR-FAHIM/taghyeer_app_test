// To parse this JSON data, do
//
//     final getPermissionModel = getPermissionModelFromJson(jsonString);

import 'dart:convert';

GetPermissionModel getPermissionModelFromJson(String str) => GetPermissionModel.fromJson(json.decode(str));

String getPermissionModelToJson(GetPermissionModel data) => json.encode(data.toJson());

class GetPermissionModel {
  String? result;
  Data? data;

  GetPermissionModel({
    this.result,
    this.data,
  });

  factory GetPermissionModel.fromJson(Map<String, dynamic> json) => GetPermissionModel(
    result: json["result"],
    data: Data.fromJson(json["data"]),
  );

  Map<String, dynamic> toJson() => {
    "result": result,
    "data": data!.toJson(),
  };
}

class Data {
  int? allowRecharge;
  int? allowOtf;
  int? allowUtility;
  int? allowTicket;
  int? allowCollection;
  int? allowCashin;
  int? allowCashout;
  int? allowMoneyout;
  int? allowMbanking;
  int? allowBeneficiary;
  int? allowRTN;
  int? allowSales;
  int? allowEmi;
  int? allowWithdraw;

  Data({
     this.allowRecharge,
     this.allowOtf,
     this.allowUtility,
     this.allowTicket,
     this.allowCollection,
     this.allowCashin,
     this.allowCashout,
     this.allowMoneyout,
     this.allowMbanking,
     this.allowRTN,
     this.allowBeneficiary,
     this.allowSales,
     this.allowEmi,
     this.allowWithdraw
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    allowRecharge: json["allow_recharge"],
    allowOtf: json["allow_otf"],
    allowUtility: json["allow_utility"],
    allowTicket: json["allow_ticket"],
    allowEmi: json["allow_emi"],
    allowCollection: json["allow_collection"],
    allowCashin: json["allow_cashin"],
    allowCashout: json["allow_cashout"],
    allowMoneyout: json["allow_moneyout"],
    allowMbanking: json["allow_mbanking"],
    allowRTN: json["allow_rtn"],
    allowBeneficiary: json["allow_benificiary"],
    allowSales: json["allow_sales"],
    allowWithdraw: json["allow_withdraw"],
  );

  Map<String, dynamic> toJson() => {
    "allow_recharge": allowRecharge,
    "allow_otf": allowOtf,
    "allow_utility": allowUtility,
    "allow_ticket": allowTicket,
    "allow_emi": allowEmi,
    "allow_collection": allowCollection,
    "allow_cashin": allowCashin,
    "allow_cashout": allowCashout,
    "allow_moneyout": allowMoneyout,
    "allow_mbanking": allowMbanking,
    "allow_benificiary": allowBeneficiary,
    "allow_rtn": allowRTN,
    "allow_sales": allowSales,
    "allow_withdraw": allowWithdraw,
  };
}
