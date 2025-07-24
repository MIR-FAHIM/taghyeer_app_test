// To parse this JSON data, do
//
//     final dueListOfCustomerModel = dueListOfCustomerModelFromJson(jsonString);

import 'dart:convert';

DueListOfCustomerModel dueListOfCustomerModelFromJson(String str) => DueListOfCustomerModel.fromJson(json.decode(str));

String dueListOfCustomerModelToJson(DueListOfCustomerModel data) => json.encode(data.toJson());

class DueListOfCustomerModel {
  bool? success;
  List<DatumCustomerDue>? data;

  DueListOfCustomerModel({
     this.success,
     this.data,
  });

  factory DueListOfCustomerModel.fromJson(Map<String, dynamic> json) => DueListOfCustomerModel(
    success: json["success"],
    data: List<DatumCustomerDue>.from(json["data"].map((x) => DatumCustomerDue.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "data": List<dynamic>.from(data!.map((x) => x.toJson())),
  };
}

class DatumCustomerDue {
  int id;
  int customerId;
  int merchantId;
  String amount;
  String? paidAmountTotal;
  String pendingAmountTotal;
  String details;
  dynamic productId;
  String status;
  int isPaid;
  int isActive;
  int isSmsSent;
  int isPartials;
  dynamic dueLastDate;
  DateTime createdAt;
  DateTime updatedAt;
  String customerName;
  String customerMobile;

  DatumCustomerDue({
    required this.id,
    required this.customerId,
    required this.merchantId,
    required this.amount,
    this.paidAmountTotal,
    required this.pendingAmountTotal,
    required this.details,
    required this.productId,
    required this.status,
    required this.isPaid,
    required this.isActive,
    required this.isSmsSent,
    required this.isPartials,
    required this.dueLastDate,
    required this.createdAt,
    required this.updatedAt,
    required this.customerName,
    required this.customerMobile,
  });

  factory DatumCustomerDue.fromJson(Map<String, dynamic> json) => DatumCustomerDue(
    id: json["id"],
    customerId: json["customer_id"],
    merchantId: json["merchant_id"],
    amount: json["amount"],
    paidAmountTotal: json["paid_amount_total"] ,
    pendingAmountTotal: json["pending_amount_total"] ?? json["amount"],
    details: json["details"],
    productId: json["product_id"],
    status: json["status"],
    isPaid: json["is_paid"],
    isActive: json["is_active"],
    isSmsSent: json["is_sms_sent"],
    isPartials: json["is_partials"],
    dueLastDate: json["due_last_date"],
    createdAt: DateTime.parse(json["created_at"]),
    updatedAt: DateTime.parse(json["updated_at"]),
    customerName: json["customer_name"],
    customerMobile: json["customer_mobile"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "customer_id": customerId,
    "merchant_id": merchantId,
    "amount": amount,
    "pending_amount_total": pendingAmountTotal,
    "paid_amount_total": paidAmountTotal,
    "details": details,
    "product_id": productId,
    "status": status,
    "is_paid": isPaid,
    "is_active": isActive,
    "is_sms_sent": isSmsSent,
    "is_partials": isPartials,
    "due_last_date": dueLastDate,
    "created_at": createdAt.toIso8601String(),
    "updated_at": updatedAt.toIso8601String(),
    "customer_name": customerName,
    "customer_mobile": customerMobile,
  };
}
