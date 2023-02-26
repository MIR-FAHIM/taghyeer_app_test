class BillPayDetails {
  String? result;
  BillPayDetailsData? data;

  BillPayDetails({this.result, this.data});

  BillPayDetails.fromJson(Map<String, dynamic> json) {
    result = json['result'];
    data = json['data'] != null ? BillPayDetailsData.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['result'] = result;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class BillPayDetailsData {
  int? id;
  String? billerType;
  String? billName;
  String? billNo;
  String? billerAccNo;
  String? billerMobile;
  String? billFrom;
  String? billTo;
  String? billGenDate;
  String? billDueDate;
  String? charge;
  String? billTotalAmount;
  String? paymentStatus;
  String? transactionId;
  String? paymentDate;
  String? createdAt;

  BillPayDetailsData(
      {this.id,
      this.billerType,
      this.billName,
      this.billNo,
      this.billerAccNo,
      this.billerMobile,
      this.billFrom,
      this.billTo,
      this.billGenDate,
      this.billDueDate,
      this.charge,
      this.billTotalAmount,
      this.paymentStatus,
      this.transactionId,
      this.paymentDate,
      this.createdAt});

  BillPayDetailsData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    billerType = json['biller_type'];
    billName = json['bill_name'];
    billNo = json['bill_no'];
    billerAccNo = json['biller_acc_no'];
    billerMobile = json['biller_mobile'];
    billFrom = json['bill_from'];
    billTo = json['bill_to'];
    billGenDate = json['bill_gen_date'];
    billDueDate = json['bill_due_date'];
    charge = json['charge'];
    billTotalAmount = json['bill_total_amount'];
    paymentStatus = json['payment_status'];
    transactionId = json['transaction_id'];
    paymentDate = json['payment_date'];
    createdAt = json['created_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['biller_type'] = billerType;
    data['bill_name'] = billName;
    data['bill_no'] = billNo;
    data['biller_acc_no'] = billerAccNo;
    data['biller_mobile'] = billerMobile;
    data['bill_from'] = billFrom;
    data['bill_to'] = billTo;
    data['bill_gen_date'] = billGenDate;
    data['bill_due_date'] = billDueDate;
    data['charge'] = charge;
    data['bill_total_amount'] = billTotalAmount;
    data['payment_status'] = paymentStatus;
    data['transaction_id'] = transactionId;
    data['payment_date'] = paymentDate;
    data['created_at'] = createdAt;
    return data;
  }
}
