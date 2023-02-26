import 'package:paystation/app/models/ad_banner_model.dart';
import 'package:paystation/app/models/transaction_verify_payment.dart';

abstract class TransactionChargeRepositoryInterface {
  Future<List<TransactionVerifyPaymentModel>> getTransactionPaymentMethods();

  Future transactionVerify(
    String paymentMethod,
    String txid,
  );
  Future<List<AdBannerModel>> getBanner();
}
