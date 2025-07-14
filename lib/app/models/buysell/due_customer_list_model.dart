// To parse this JSON data, do
//
//     final dueCustomerListModel = dueCustomerListModelFromJson(jsonString);

import 'dart:convert';

DueCustomerListModel dueCustomerListModelFromJson(String str) => DueCustomerListModel.fromJson(json.decode(str));

String dueCustomerListModelToJson(DueCustomerListModel data) => json.encode(data.toJson());

class DueCustomerListModel {
  bool? success;
  List<DatumCustomer>? data;

  DueCustomerListModel({
     this.success,
     this.data,
  });

  factory DueCustomerListModel.fromJson(Map<String, dynamic> json) => DueCustomerListModel(
    success: json["success"],
    data: List<DatumCustomer>.from(json["data"].map((x) => DatumCustomer.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "data": List<dynamic>.from(data!.map((x) => x.toJson())),
  };
}

class DatumCustomer {
  int? id;
  String? name;
  String? mobile;
  String? email;
  int? isRegular;
  int? isActive;
  String? address;
  int? merchantId;
  DateTime? createdAt;
  DateTime? updatedAt;

  DatumCustomer({
     this.id,
     this.name,
     this.mobile,
     this.email,
     this.isRegular,
     this.isActive,
     this.address,
     this.merchantId,
     this.createdAt,
     this.updatedAt,
  });

  factory DatumCustomer.fromJson(Map<String, dynamic> json) => DatumCustomer(
    id: json["id"],
    name: json["name"],
    mobile: json["mobile"],
    email: json["email"],
    isRegular: json["is_regular"],
    isActive: json["is_active"],
    address: json["address"],
    merchantId: json["merchant_id"],
    createdAt: DateTime.parse(json["created_at"]),
    updatedAt: DateTime.parse(json["updated_at"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "mobile": mobile,
    "email": email,
    "is_regular": isRegular,
    "is_active": isActive,
    "address": address,
    "merchant_id": merchantId,
    "created_at": createdAt!.toIso8601String(),
    "updated_at": updatedAt!.toIso8601String(),
  };
}
