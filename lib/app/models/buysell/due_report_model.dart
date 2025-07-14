// To parse this JSON data, do
//
//     final dueReportModel = dueReportModelFromJson(jsonString);

import 'dart:convert';

DueReportModel dueReportModelFromJson(String str) => DueReportModel.fromJson(json.decode(str));

String dueReportModelToJson(DueReportModel data) => json.encode(data.toJson());

class DueReportModel {
  bool? success;
  List<DatumCustomerReport>? data;
  GrandTotals? grandTotals;

  DueReportModel({
     this.success,
     this.data,
     this.grandTotals,
  });

  factory DueReportModel.fromJson(Map<String, dynamic> json) => DueReportModel(
    success: json["success"],
    data: List<DatumCustomerReport>.from(json["data"].map((x) => DatumCustomerReport.fromJson(x))),
    grandTotals: GrandTotals.fromJson(json["grand_totals"]),
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "data": List<dynamic>.from(data!.map((x) => x.toJson())),
    "grand_totals": grandTotals!.toJson(),
  };
}

class DatumCustomerReport {
  int customerId;
  String customerName;
  String customerMobile;
  String totalPending;
  String totalCompleted;

  DatumCustomerReport({
    required this.customerId,
    required this.customerName,
    required this.customerMobile,
    required this.totalPending,
    required this.totalCompleted,
  });

  factory DatumCustomerReport.fromJson(Map<String, dynamic> json) => DatumCustomerReport(
    customerId: json["customer_id"],
    customerName: json["customer_name"],
    customerMobile: json["customer_mobile"],
    totalPending: json["total_pending"],
    totalCompleted: json["total_completed"],
  );

  Map<String, dynamic> toJson() => {
    "customer_id": customerId,
    "customer_name": customerName,
    "customer_mobile": customerMobile,
    "total_pending": totalPending,
    "total_completed": totalCompleted,
  };
}

class GrandTotals {
  int totalPending;
  int totalCompleted;

  GrandTotals({
    required this.totalPending,
    required this.totalCompleted,
  });

  factory GrandTotals.fromJson(Map<String, dynamic> json) => GrandTotals(
    totalPending: json["total_pending"],
    totalCompleted: json["total_completed"],
  );

  Map<String, dynamic> toJson() => {
    "total_pending": totalPending,
    "total_completed": totalCompleted,
  };
}
