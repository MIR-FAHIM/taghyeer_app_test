// To parse this JSON data, do
//
//     final detailReportTableModel = detailReportTableModelFromJson(jsonString);

import 'dart:convert';

DetailReportTableModel detailReportTableModelFromJson(String str) => DetailReportTableModel.fromJson(json.decode(str));

String detailReportTableModelToJson(DetailReportTableModel data) => json.encode(data.toJson());

class DetailReportTableModel {
  String? result;
  List<DatumTable>? data;

  DetailReportTableModel({
     this.result,
     this.data,
  });

  factory DetailReportTableModel.fromJson(Map<String, dynamic> json) => DetailReportTableModel(
    result: json["result"],
    data: List<DatumTable>.from(json["data"].map((x) => DatumTable.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "result": result,
    "data": List<dynamic>.from(data!.map((x) => x.toJson())),
  };
}

class DatumTable {
  int id;
  int typeId;
  int sender;
  int receiver;
  double amount;
  double senderPreBalance;
  double senderNewBalance;
  double receiverPreBalance;
  double receiverNewBalance;
  String method;
  dynamic referId;
  String trxId;
  String invoiceNumber;
  String paymentMethod;
  String description;
  DateTime tranTime;
  dynamic remark;
  DateTime createdAt;
  int createdBy;
  dynamic updatedAt;
  dynamic updatedBy;
  String activationStatus;
  String type;

  DatumTable({
    required this.id,
    required this.typeId,
    required this.sender,
    required this.receiver,
    required this.amount,
    required this.senderPreBalance,
    required this.senderNewBalance,
    required this.receiverPreBalance,
    required this.receiverNewBalance,
    required this.method,
    required this.referId,
    required this.trxId,
    required this.invoiceNumber,
    required this.paymentMethod,
    required this.description,
    required this.tranTime,
    required this.remark,
    required this.createdAt,
    required this.createdBy,
    required this.updatedAt,
    required this.updatedBy,
    required this.activationStatus,
    required this.type,
  });

  factory DatumTable.fromJson(Map<String, dynamic> json) => DatumTable(
    id: json["id"],
    typeId: json["type_id"],
    sender: json["sender"],
    receiver: json["receiver"],
    amount: json["amount"]?.toDouble(),
    senderPreBalance: json["sender_pre_balance"].toDouble(),
    senderNewBalance: json["sender_new_balance"].toDouble(),
    receiverPreBalance: json["receiver_pre_balance"].toDouble(),
    receiverNewBalance: json["receiver_new_balance"]?.toDouble(),
    method: json["method"],
    referId: json["refer_id"],
    trxId: json["trxId"] ?? "",
    invoiceNumber: json["invoice_number"]??"",
    paymentMethod: json["payment_method"] ?? "",
    description: json["description"]??"",
    tranTime: DateTime.parse(json["tran_time"]),
    remark: json["remark"],
    createdAt: DateTime.parse(json["created_at"]),
    createdBy: json["created_by"],
    updatedAt: json["updated_at"],
    updatedBy: json["updated_by"],
    activationStatus: json["activation_status"],
    type: json["type"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "type_id": typeId,
    "sender": sender,
    "receiver": receiver,
    "amount": amount,
    "sender_pre_balance": senderPreBalance,
    "sender_new_balance": senderNewBalance,
    "receiver_pre_balance": receiverPreBalance,
    "receiver_new_balance": receiverNewBalance,
    "method": method,
    "refer_id": referId,
    "trxId": trxId,
    "invoice_number": invoiceNumber,
    "payment_method": paymentMethod,
    "description": description,
    "tran_time": tranTime.toIso8601String(),
    "remark": remark,
    "created_at": createdAt.toIso8601String(),
    "created_by": createdBy,
    "updated_at": updatedAt,
    "updated_by": updatedBy,
    "activation_status": activationStatus,
    "type": type,
  };
}
