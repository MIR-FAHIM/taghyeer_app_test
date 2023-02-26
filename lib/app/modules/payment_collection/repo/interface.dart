abstract class PaymentCollectionRepositoryInterface {
  Future getPaymentCollectionUrl(
    String amount,
    String name,
    String phone,
    String email,
    String desc,
  );
  Future getReports({String searchValue = ''});
}
