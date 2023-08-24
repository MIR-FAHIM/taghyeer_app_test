// To parse this JSON data, do
//
//     final emiBankTenureModel = emiBankTenureModelFromJson(jsonString);

import 'dart:convert';

EmiBankTenureModel emiBankTenureModelFromJson(String str) => EmiBankTenureModel.fromJson(json.decode(str));

String emiBankTenureModelToJson(EmiBankTenureModel data) => json.encode(data.toJson());

class EmiBankTenureModel {
  String message;
  dynamic errors;
  List<DatumTenure> data;
  String version;
  int timestamp;

  EmiBankTenureModel({
    required this.message,
    required this.errors,
    required this.data,
    required this.version,
    required this.timestamp,
  });

  factory EmiBankTenureModel.fromJson(Map<String, dynamic> json) => EmiBankTenureModel(
    message: json["message"],
    errors: json["errors"],
    data: List<DatumTenure>.from(json["data"].map((x) => DatumTenure.fromJson(x))),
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

class DatumTenure {
  int id;
  String tenure;

  DatumTenure({
    required this.id,
    required this.tenure,
  });

  factory DatumTenure.fromJson(Map<String, dynamic> json) => DatumTenure(
    id: json["id"],
    tenure: json["tenure"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "tenure": tenure,
  };
}
