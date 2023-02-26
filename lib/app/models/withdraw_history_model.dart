class WithdrawHistoryModel {
  String? result;
  List<Data>? data;

  WithdrawHistoryModel({this.result, this.data});

  WithdrawHistoryModel.fromJson(Map<String, dynamic> json) {
    result = json['result'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['result'] = this.result;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  String? trxTime;
  int? bankType;
  String? bankName;
  String? accNo;
  String? accName;
  String? routingNo;
  int? amount;
  String? status;

  Data({this.trxTime, this.bankType, this.bankName, this.accNo, this.accName, this.routingNo, this.amount, this.status});

  Data.fromJson(Map<String, dynamic> json) {
    trxTime = json['trx_time'] ?? '';
    bankType = json['bank_type'];
    bankName = json['bank_name'] ?? '';
    accNo = json['acc_no'] ?? '';
    accName = json['acc_name'] ?? '';
    routingNo = json['routing_no'] ?? '';
    amount = json['amount'];
    status = json['status'] ?? '';
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['trx_time'] = this.trxTime;
    data['bank_type'] = this.bankType;
    data['bank_name'] = this.bankName;
    data['acc_no'] = this.accNo;
    data['acc_name'] = this.accName;
    data['routing_no'] = this.routingNo;
    data['amount'] = this.amount;
    data['status'] = this.status;
    return data;
  }
}
