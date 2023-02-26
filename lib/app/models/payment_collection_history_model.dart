class PaymentCollectionHistoryModel {
  String? result;
  List<PaymentCollectionHistoryData>? data;

  PaymentCollectionHistoryModel({this.result, this.data});

  PaymentCollectionHistoryModel.fromJson(Map<String, dynamic> json) {
    result = json['result'];
    if (json['data'] != null) {
      data = <PaymentCollectionHistoryData>[];
      json['data'].forEach((v) {
        data!.add(PaymentCollectionHistoryData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['result'] = result;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class PaymentCollectionHistoryData {
  String? custName;
  String? custPhone;
  String? custEmail;
  String? invoiceNumber;
  String? amount;
  String? trxId;
  String? trxTime;
  String? paymentMethod;

  PaymentCollectionHistoryData(
      {this.custName, this.custPhone, this.custEmail, this.invoiceNumber, this.amount, this.trxId, this.trxTime, this.paymentMethod});

  PaymentCollectionHistoryData.fromJson(Map<String, dynamic> json) {
    custName = json['cust_name'];
    custPhone = json['cust_phone'];
    custEmail = json['cust_email'];
    invoiceNumber = json['invoice_number'];
    amount = json['amount'];
    trxId = json['trxId'];
    trxTime = json['trx_time'];
    paymentMethod = json['payment_method'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['cust_name'] = custName;
    data['cust_phone'] = custPhone;
    data['cust_email'] = custEmail;
    data['invoice_number'] = invoiceNumber;
    data['amount'] = amount;
    data['trxId'] = trxId;
    data['trx_time'] = trxTime;
    data['payment_method'] = paymentMethod;
    return data;
  }
}
