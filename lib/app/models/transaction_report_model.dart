// To parse this JSON data, do
//
//     final transactionReportModel = transactionReportModelFromJson(jsonString);

import 'package:meta/meta.dart';
import 'dart:convert';

TransactionReportModel transactionReportModelFromJson(String str) => TransactionReportModel.fromJson(json.decode(str));

String transactionReportModelToJson(TransactionReportModel data) => json.encode(data.toJson());

class TransactionReportModel {
  TransactionReportModel({
    required this.result,
    required this.data,
  });

  String result;
  List<Datum> data;

  factory TransactionReportModel.fromJson(Map<String, dynamic> json) => TransactionReportModel(
        result: json["result"],
        data: List<Datum>.from(json["data"].map((x) => Datum.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "result": result,
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
      };
}

class Datum {
  Datum({
    required this.sender,
    required this.senderPreBalance,
    required this.senderNewBalance,
    required this.receiverPreBalance,
    required this.receiverNewBalance,
    required this.amount,
    required this.trxTime,
    required this.trxName,
    required this.trxId,
    required this.invoiceNumber,
    required this.paymentMethod,
    required this.trxTypeId,
    required this.sl,
    required this.preBalance,
    required this.newBalance,
  });

  int? sender;
  dynamic senderPreBalance;
  dynamic senderNewBalance;
  dynamic receiverPreBalance;
  dynamic receiverNewBalance;
  dynamic amount;
  DateTime? trxTime;
  String? trxName;
  dynamic trxId;
  dynamic invoiceNumber;
  dynamic paymentMethod;
  String? trxTypeId;
  int? sl;
  dynamic preBalance;
  dynamic newBalance;

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        sender: json["sender"],
        senderPreBalance: json["sender_pre_balance"],
        senderNewBalance: json["sender_new_balance"],
        receiverPreBalance: json["receiver_pre_balance"],
        receiverNewBalance: json["receiver_new_balance"],
        amount: json["amount"],
        trxTime: DateTime.parse(json["trx_time"]),
        trxName: json["trx_name"],
        trxId: json["trxId"],
        invoiceNumber: json["invoice_number"],
        paymentMethod: json["payment_method"],
        trxTypeId: json["trx_type_id"].toString(),
        sl: json["sl"],
        preBalance: json["pre_balance"],
        newBalance: json["new_balance"],
      );

  Map<String, dynamic> toJson() => {
        "sender": sender,
        "sender_pre_balance": senderPreBalance,
        "sender_new_balance": senderNewBalance,
        "receiver_pre_balance": receiverPreBalance,
        "receiver_new_balance": receiverNewBalance,
        "amount": amount,
        "trx_time": trxTime!.toIso8601String(),
        "trx_name": trxName,
        "trxId": trxId,
        "invoice_number": invoiceNumber,
        "payment_method": paymentMethod,
        "trx_type_id": trxTypeId,
        "sl": sl,
        "pre_balance": preBalance,
        "new_balance": newBalance,
      };
}

// class TransactionReportModel {
//   TransactionReportModel({
//     required this.result,
//     required this.data,
//   });
//   late final String result;
//   late final List<Data> data;

//   TransactionReportModel.fromJson(Map<String, dynamic> json) {
//     result = json['result'];
//     data = List.from(json['data']).map((e) => Data.fromJson(e)).toList();
//   }

//   Map<String, dynamic> toJson() {
//     final _data = <String, dynamic>{};
//     _data['result'] = result;
//     _data['data'] = data.map((e) => e.toJson()).toList();
//     return _data;
//   }
// }

// class Data {
//   Data({
//     required this.custName,
//     required this.custPhone,
//     required this.custEmail,
//     required this.invoiceNumber,
//     required this.amount,
//     required this.trxId,
//     required this.trxTime,
//     required this.paymentMethod,
//   });
//   late final String custName;
//   late final String custPhone;
//   late final String custEmail;
//   late final String invoiceNumber;
//   late final String amount;
//   late final String trxId;
//   late final String trxTime;
//   late final String paymentMethod;

//   Data.fromJson(Map<String, dynamic> json) {
//     custName = json['cust_name'];
//     custPhone = json['cust_phone'];
//     custEmail = json['cust_email'];
//     invoiceNumber = json['invoice_number'];
//     amount = json['amount'];
//     trxId = json['trxId'];
//     trxTime = json['trx_time'];
//     paymentMethod = json['payment_method'];
//   }

//   Map<String, dynamic> toJson() {
//     final _data = <String, dynamic>{};
//     _data['cust_name'] = custName;
//     _data['cust_phone'] = custPhone;
//     _data['cust_email'] = custEmail;
//     _data['invoice_number'] = invoiceNumber;
//     _data['amount'] = amount;
//     _data['trxId'] = trxId;
//     _data['trx_time'] = trxTime;
//     _data['payment_method'] = paymentMethod;
//     return _data;
//   }
// }
// // class TransactionReportModel {
// //   int? sender;
// //   int? senderPreBalance;
// //   int? senderNewBalance;
// //   double? receiverPreBalance;
// //   double? receiverNewBalance;
// //   int? amount;
// //   String? description;
// //   String? trxTime;
// //   String? trxName;
// //   int? sl;
// //   double? preBalance;
// //   double? newBalance;

// //   TransactionReportModel(
// //       {this.sender,
// //       this.senderPreBalance,
// //       this.senderNewBalance,
// //       this.receiverPreBalance,
// //       this.receiverNewBalance,
// //       this.amount,
// //       this.description,
// //       this.trxTime,
// //       this.trxName,
// //       this.sl,
// //       this.preBalance,
// //       this.newBalance});

// //   TransactionReportModel.fromJson(Map<String, dynamic> json) {
// //     sender = json['sender'];
// //     senderPreBalance = json['sender_pre_balance'];
// //     senderNewBalance = json['sender_new_balance'];
// //     receiverPreBalance = json['receiver_pre_balance'];
// //     receiverNewBalance = json['receiver_new_balance'];
// //     amount = json['amount'];
// //     description = json['description'];
// //     trxTime = json['trx_time'];
// //     trxName = json['trx_name'];
// //     sl = json['sl'];
// //     preBalance = json['pre_balance'];
// //     newBalance = json['new_balance'];
// //   }

// //   Map<String, dynamic> toJson() {
// //     final Map<String, dynamic> data = new Map<String, dynamic>();
// //     data['sender'] = this.sender;
// //     data['sender_pre_balance'] = this.senderPreBalance;
// //     data['sender_new_balance'] = this.senderNewBalance;
// //     data['receiver_pre_balance'] = this.receiverPreBalance;
// //     data['receiver_new_balance'] = this.receiverNewBalance;
// //     data['amount'] = this.amount;
// //     data['description'] = this.description;
// //     data['trx_time'] = this.trxTime;
// //     data['trx_name'] = this.trxName;
// //     data['sl'] = this.sl;
// //     data['pre_balance'] = this.preBalance;
// //     data['new_balance'] = this.newBalance;
// //     return data;
// //   }
// // }
