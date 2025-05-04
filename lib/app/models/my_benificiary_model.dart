// To parse this JSON data, do
//
//     final myBenificiaryListModel = myBenificiaryListModelFromJson(jsonString);

import 'dart:convert';

MyBenificiaryListModel myBenificiaryListModelFromJson(String str) => MyBenificiaryListModel.fromJson(json.decode(str));

String myBenificiaryListModelToJson(MyBenificiaryListModel data) => json.encode(data.toJson());

class MyBenificiaryListModel {
  bool? result;
  String? message;
  List<DatumBeniFi>? data;

  MyBenificiaryListModel({
     this.result,
     this.message,
     this.data,
  });

  factory MyBenificiaryListModel.fromJson(Map<String, dynamic> json) => MyBenificiaryListModel(
    result: json["result"],
    message: json["message"],
    data: List<DatumBeniFi>.from(json["data"].map((x) => DatumBeniFi.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "result": result,
    "message": message,
    "data": List<dynamic>.from(data!.map((x) => x.toJson())),
  };
}

class DatumBeniFi {
  String accNo;
  String customerName;
  String mobileNo;
  String outletName;

  DatumBeniFi({
    required this.accNo,
    required this.customerName,
    required this.mobileNo,
    required this.outletName,
  });

  factory DatumBeniFi.fromJson(Map<String, dynamic> json) => DatumBeniFi(
    accNo: json["acc_no"],
    customerName: json["customer_name"],
    mobileNo: json["mobile_no"],
    outletName: json["outlet_name"],
  );

  Map<String, dynamic> toJson() => {
    "acc_no": accNo,
    "customer_name": customerName,
    "mobile_no": mobileNo,
    "outlet_name": outletName,
  };
}
