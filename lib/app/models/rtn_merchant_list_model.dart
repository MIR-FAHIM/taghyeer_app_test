// To parse this JSON data, do
//
//     final rtnMerchantList = rtnMerchantListFromJson(jsonString);

import 'dart:convert';

List<RtnMerchantList> rtnMerchantListFromJson(String str) => List<RtnMerchantList>.from(json.decode(str).map((x) => RtnMerchantList.fromJson(x)));

String rtnMerchantListToJson(List<RtnMerchantList> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class RtnMerchantList {
  int? id;
  String? company;

  RtnMerchantList({
     this.id,
     this.company,
  });

  factory RtnMerchantList.fromJson(Map<String, dynamic> json) => RtnMerchantList(
    id: json["id"],
    company: json["company"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "company": company,
  };
}
