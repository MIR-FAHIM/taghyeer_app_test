class BankModel {
  int? id;
  String? bankName;
  String? logo;

  BankModel({this.id, this.bankName, this.logo});

  BankModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    bankName = json['bank_name'];
    logo = json['logo_url'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['bank_name'] = this.bankName;
    data['logo_url'] = this.logo;
    return data;
  }
}
