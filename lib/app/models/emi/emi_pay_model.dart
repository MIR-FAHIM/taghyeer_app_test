// To parse this JSON data, do
//
//     final emiBankPaymentModel = emiBankPaymentModelFromJson(jsonString);

import 'dart:convert';

EmiBankPaymentModel emiBankPaymentModelFromJson(String str) => EmiBankPaymentModel.fromJson(json.decode(str));

String emiBankPaymentModelToJson(EmiBankPaymentModel data) => json.encode(data.toJson());

class EmiBankPaymentModel {
  String? message;
  dynamic errors;
  Data? data;
  String? version;
  int? timestamp;

  EmiBankPaymentModel({
     this.message,
     this.errors,
     this.data,
     this.version,
     this.timestamp,
  });

  factory EmiBankPaymentModel.fromJson(Map<String, dynamic> json) => EmiBankPaymentModel(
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
  String statusCode;
  String status;
  String message;
  String paymentAmount;
  String invoiceNumber;
  String paymentUrl;

  Data({
    required this.statusCode,
    required this.status,
    required this.message,
    required this.paymentAmount,
    required this.invoiceNumber,
    required this.paymentUrl,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    statusCode: json["status_code"],
    status: json["status"],
    message: json["message"],
    paymentAmount: json["payment_amount"],
    invoiceNumber: json["invoice_number"],
    paymentUrl: json["payment_url"],
  );

  Map<String, dynamic> toJson() => {
    "status_code": statusCode,
    "status": status,
    "message": message,
    "payment_amount": paymentAmount,
    "invoice_number": invoiceNumber,
    "payment_url": paymentUrl,
  };
}
