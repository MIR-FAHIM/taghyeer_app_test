// To parse this JSON data, do
//
//     final dueListByDateModel = dueListByDateModelFromJson(jsonString);

import 'dart:convert';

DueListByDateModel dueListByDateModelFromJson(String str) => DueListByDateModel.fromJson(json.decode(str));

String dueListByDateModelToJson(DueListByDateModel data) => json.encode(data.toJson());

class DueListByDateModel {
  bool? success;
  List<DatumDue>? data;
  GrandTotalsBydate? grandTotals;

  DueListByDateModel({
     this.success,
     this.data,
    this.grandTotals,
  });

  factory DueListByDateModel.fromJson(Map<String, dynamic> json) => DueListByDateModel(
    success: json["success"],
    data: List<DatumDue>.from(json["data"].map((x) => DatumDue.fromJson(x))),
    grandTotals: GrandTotalsBydate.fromJson(json["summary"]),
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "data": List<dynamic>.from(data!.map((x) => x.toJson())),
    "summary": grandTotals!.toJson(),
  };
}

class DatumDue {
  int? id;
  int? customerId;
  int? merchantId;
  String? amount;
  String? paidAmountTotal;
  String? pendingAmountTotal;
  String? details;
  int? productId;
  String? status;
  int? isPaid;
  int? isActive;
  int? isSmsSent;
  int? isPartials;
  String? dueLastDate;
  DateTime? createdAt;
  DateTime? updatedAt;
  String? name;
  String? mobile;

  DatumDue({
     this.id,
     this.customerId,
     this.merchantId,
     this.amount,
     this.paidAmountTotal,
     this.pendingAmountTotal,
     this.details,
     this.productId,
     this.status,
     this.isPaid,
     this.isActive,
     this.isSmsSent,
     this.isPartials,
     this.dueLastDate,
     this.createdAt,
     this.updatedAt,
     this.name,
     this.mobile,
  });

  factory DatumDue.fromJson(Map<String, dynamic> json) => DatumDue(
    id: json["id"],
    customerId: json["customer_id"],
    merchantId: json["merchant_id"],
    amount: json["amount"],
    paidAmountTotal: json["paid_amount_total"] ,
    pendingAmountTotal: json["pending_amount_total"] ?? json["amount"],
    details: json["details"],
    productId: json["product_id"] ?? 0,
    status: json["status"],
    isPaid: json["is_paid"],
    isActive: json["is_active"],
    isSmsSent: json["is_sms_sent"],
    isPartials: json["is_partials"],
    dueLastDate: json["due_last_date"] == null ? null : DateTime.parse(json["due_last_date"]).toString(),
    createdAt: DateTime.parse(json["created_at"]),
    updatedAt: DateTime.parse(json["updated_at"]),
    name: json["name"],
    mobile: json["mobile"],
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
    "created_at": createdAt!.toIso8601String(),
    "updated_at": updatedAt!.toIso8601String(),
    "name": name,
    "mobile": mobile,
  };
}
class GrandTotalsBydate {
  String? totalPending;
  String? totalCompleted;

  GrandTotalsBydate({
     this.totalPending,
     this.totalCompleted,
  });

  factory GrandTotalsBydate.fromJson(Map<String, dynamic> json) => GrandTotalsBydate(
    totalPending: json["total_pending"],
    totalCompleted: json["total_completed"],
  );

  Map<String, dynamic> toJson() => {
    "total_pending": totalPending,
    "total_completed": totalCompleted,
  };
}