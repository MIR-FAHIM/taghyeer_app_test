
import 'package:paystation/app/models/bank_model.dart';
import 'package:paystation/app/models/user_bank_information_model.dart';

abstract class BankInfoRepositoryInterface {
  Future<List<BankModel>> getBankList();

  Future saveBankInfo(String bankId, String accountName, String accounNo, String routingNo);
  Future editBankInfo(String bankId, String accountName, String accounNo, String routingNo);
  Future deleteBankInfo(String accId);
  Future<List<UserBankInformationModel>> getBankInfo();
}
