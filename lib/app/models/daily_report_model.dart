class DailyReportModel {
  String? result;
  double? openingBalance;
  double? paymentCollection;
  double? rechargeCommission;
  double? otfCommission;
  double? totalCredit;
  double? rechargeAmount;
  double? billPayment;
  double? ticketPurchase;
  double? serviceCharge;
  double? withdrawAmount;
  double? totalDebit;
  double? closingBalance;

  DailyReportModel(
      {this.result,
      this.openingBalance,
      this.paymentCollection,
      this.rechargeCommission,
      this.otfCommission,
      this.totalCredit,
      this.rechargeAmount,
      this.billPayment,
      this.ticketPurchase,
      this.serviceCharge,
      this.withdrawAmount,
      this.totalDebit,
      this.closingBalance});

  DailyReportModel.fromJson(Map<String, dynamic> json) {
    result = json['result'];
    openingBalance = double.parse(json['opening_balance'].toString());
    paymentCollection = double.parse(json['payment_collection'].toString());
    rechargeCommission = double.parse(json['recharge_commission'].toString());
    otfCommission = double.parse(json['otf_commission'].toString());
    totalCredit = double.parse(json['total_credit'].toString());
    rechargeAmount = double.parse(json['recharge_amount'].toString());
    billPayment = double.parse(json['bill_payment'].toString());
    ticketPurchase = double.parse(json['ticket_purchase'].toString());
    serviceCharge = double.parse(json['service_charge'].toString());
    withdrawAmount = double.parse(json['withdraw_amount'].toString());
    totalDebit = double.parse(json['total_debit'].toString());
    closingBalance = double.parse(json['closing_balance'].toString());
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['result'] = this.result;
    data['opening_balance'] = this.openingBalance;
    data['payment_collection'] = this.paymentCollection;
    data['recharge_commission'] = this.rechargeCommission;
    data['otf_commission'] = this.otfCommission;
    data['total_credit'] = this.totalCredit;
    data['recharge_amount'] = this.rechargeAmount;
    data['bill_payment'] = this.billPayment;
    data['ticket_purchase'] = this.ticketPurchase;
    data['service_charge'] = this.serviceCharge;
    data['withdraw_amount'] = this.withdrawAmount;
    data['total_debit'] = this.totalDebit;
    data['closing_balance'] = this.closingBalance;
    return data;
  }
}
