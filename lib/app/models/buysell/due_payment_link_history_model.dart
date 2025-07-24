// To parse this JSON data, do
//
//     final dueListByDateModel = dueListByDateModelFromJson(jsonString);

import 'dart:convert';

DuePaymentHistoryModel dueListByDateModelFromJson(String str) => DuePaymentHistoryModel.fromJson(json.decode(str));

String dueListByDateModelToJson(DuePaymentHistoryModel data) => json.encode(data.toJson());

class DuePaymentHistoryModel {
  bool? success;
  String? message;
  List<DatumDuePayment>? data;

  DuePaymentHistoryModel({
     this.success,
     this.message,
     this.data,
  });

  factory DuePaymentHistoryModel.fromJson(Map<String, dynamic> json) => DuePaymentHistoryModel(
    success: json["success"],
    message: json["message"],
    data: List<DatumDuePayment>.from(json["data"].map((x) => DatumDuePayment.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "message": message,
    "data": List<dynamic>.from(data!.map((x) => x.toJson())),
  };
}

class DatumDuePayment {
  int dueId;
  int merchantId;
  int? duePaymentHistoryId;
  double? paidAmount;
  String? trxId;
  double? remainingAmount;
  String? createdAt;
  String dueCustomerName;
  String dueCustomerMobile;

  DatumDuePayment({
    required this.dueId,
    required this.merchantId,
     this.duePaymentHistoryId,
     this.paidAmount,
     this.trxId,
     this.remainingAmount,
     this.createdAt,
    required this.dueCustomerName,
    required this.dueCustomerMobile,
  });

  factory DatumDuePayment.fromJson(Map<String, dynamic> json) => DatumDuePayment(
    dueId: json["due_id"],
    merchantId: json["merchant_id"],
    duePaymentHistoryId: json["due_payment_history_id"],
    paidAmount:json["paid_amount"] == null ? 0.0: double.parse(json["paid_amount"]),
    trxId: json["trx_id"],
    remainingAmount:json["remaining_amount"] ==  null ? 0.0 : double.parse(json["remaining_amount"]),
    createdAt: json["created_at"],
    dueCustomerName: json["due_customer_name"],
    dueCustomerMobile: json["due_customer_mobile"],
  );

  Map<String, dynamic> toJson() => {
    "due_id": dueId,
    "merchant_id": merchantId,
    "due_payment_history_id": duePaymentHistoryId,
    "paid_amount": paidAmount,
    "trx_id": trxId,
    "remaining_amount": remainingAmount,
    "created_at": createdAt,
    "due_customer_name": dueCustomerName,
    "due_customer_mobile": dueCustomerMobile,
  };
}
