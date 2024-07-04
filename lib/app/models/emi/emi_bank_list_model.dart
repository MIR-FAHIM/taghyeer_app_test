// To parse this JSON data, do
//
//     final emiBankListModel = emiBankListModelFromJson(jsonString);

import 'dart:convert';

EmiBankListModel emiBankListModelFromJson(String str) => EmiBankListModel.fromJson(json.decode(str));

String emiBankListModelToJson(EmiBankListModel data) => json.encode(data.toJson());

class EmiBankListModel {
  String message;
  dynamic errors;
  List<DatumEmiBank> data;
  String version;
  int timestamp;

  EmiBankListModel({
    required this.message,
    required this.errors,
    required this.data,
    required this.version,
    required this.timestamp,
  });

  factory EmiBankListModel.fromJson(Map<String, dynamic> json) => EmiBankListModel(
    message: json["message"],
    errors: json["errors"],
    data: List<DatumEmiBank>.from(json["data"].map((x) => DatumEmiBank.fromJson(x))),
    version: json["version"],
    timestamp: json["timestamp"],
  );

  Map<String, dynamic> toJson() => {
    "message": message,
    "errors": errors,
    "data": List<dynamic>.from(data.map((x) => x.toJson())),
    "version": version,
    "timestamp": timestamp,
  };
}

class DatumEmiBank {
  int? id;
  String? name;
  String? logo;

  DatumEmiBank({
     this.id,
     this.name,
     this.logo,
  });

  factory DatumEmiBank.fromJson(Map<String, dynamic> json) => DatumEmiBank(
    id: json["id"],
    name: json["name"],
    logo: json["logo"]
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "logo": logo
  };
}
