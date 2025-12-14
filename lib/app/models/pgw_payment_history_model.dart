// To parse this JSON data, do
//
//     final pgwPaymentModel = pgwPaymentModelFromJson(jsonString);

import 'dart:convert';

PgwPaymentModel pgwPaymentModelFromJson(String str) => PgwPaymentModel.fromJson(json.decode(str));

String pgwPaymentModelToJson(PgwPaymentModel data) => json.encode(data.toJson());

class PgwPaymentModel {
  String? statusCode;
  String? status;
  String? message;
  List<DatumHis>? data;

  PgwPaymentModel({
     this.statusCode,
     this.status,
     this.message,
     this.data,
  });

  factory PgwPaymentModel.fromJson(Map<String, dynamic> json) => PgwPaymentModel(
    statusCode: json["status_code"],
    status: json["status"],
    message: json["message"],
    data: List<DatumHis>.from(json["data"].map((x) => DatumHis.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "status_code": statusCode,
    "status": status,
    "message": message,
    "data": List<dynamic>.from(data!.map((x) => x.toJson())),
  };
}

class DatumHis {
  String invoiceNumber;
  String trxStatus;
  String trxId;
  int trxAmount;
  DateTime trxDate;
  String requestAmount;
  String paymentAmount;
  DateTime orderDateTime;
  String payerMobileNo;
  String paymentMethod;
  String reference;
  String optA;
  dynamic optB;
  dynamic optC;

  DatumHis({
    required this.invoiceNumber,
    required this.trxStatus,
    required this.trxId,
    required this.trxAmount,
    required this.trxDate,
    required this.requestAmount,
    required this.paymentAmount,
    required this.orderDateTime,
    required this.payerMobileNo,
    required this.paymentMethod,
    required this.reference,
    required this.optA,
    required this.optB,
    required this.optC,
  });

  factory DatumHis.fromJson(Map<String, dynamic> json) => DatumHis(
    invoiceNumber: json["invoice_number"],
    trxStatus: json["trx_status"],
    trxId: json["trx_id"],
    trxAmount: json["trx_amount"],
    trxDate: DateTime.parse(json["trx_date"]),
    requestAmount: json["request_amount"],
    paymentAmount: json["payment_amount"],
    orderDateTime: DateTime.parse(json["order_date_time"]),
    payerMobileNo: json["payer_mobile_no"],
    paymentMethod: json["payment_method"],
    reference: json["reference"],
    optA: json["opt_a"],
    optB: json["opt_b"],
    optC: json["opt_c"],
  );

  Map<String, dynamic> toJson() => {
    "invoice_number": invoiceNumber,
    "trx_status": trxStatus,
    "trx_id": trxId,
    "trx_amount": trxAmount,
    "trx_date": "${trxDate.year.toString().padLeft(4, '0')}-${trxDate.month.toString().padLeft(2, '0')}-${trxDate.day.toString().padLeft(2, '0')}",
    "request_amount": requestAmount,
    "payment_amount": paymentAmount,
    "order_date_time": orderDateTime.toIso8601String(),
    "payer_mobile_no": payerMobileNo,
    "payment_method": paymentMethod,
    "reference": reference,
    "opt_a": optA,
    "opt_b": optB,
    "opt_c": optC,
  };
}
