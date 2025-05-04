// To parse this JSON data, do
//
//     final rtnHistoryModel = rtnHistoryModelFromJson(jsonString);

import 'dart:convert';

List<RtnHistoryModel> rtnHistoryModelFromJson(String str) => List<RtnHistoryModel>.from(json.decode(str).map((x) => RtnHistoryModel.fromJson(x)));

String rtnHistoryModelToJson(List<RtnHistoryModel> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class RtnHistoryModel {
  String transactionId;
  String invoiceId;
  String amount;
  DateTime trxTime;
  String merchantName;
  int isDelivered;
  int status;

  RtnHistoryModel({
    required this.transactionId,
    required this.invoiceId,
    required this.amount,
    required this.trxTime,
    required this.merchantName,
    required this.isDelivered,
    required this.status,
  });

  factory RtnHistoryModel.fromJson(Map<String, dynamic> json) => RtnHistoryModel(
    transactionId: json["transaction_id"],
    invoiceId: json["invoice_id"],
    amount: json["amount"],
    trxTime: DateTime.parse(json["trx_time"]),
    merchantName:json["merchant_name"],
    isDelivered: json["is_delivered"],
    status: json["status"],
  );

  Map<String, dynamic> toJson() => {
    "transaction_id": transactionId,
    "invoice_id": invoiceId,
    "amount": amount,
    "trx_time": trxTime.toIso8601String(),
    "merchant_name": merchantName,
    "is_delivered": isDelivered,
    "status": status,
  };
}

