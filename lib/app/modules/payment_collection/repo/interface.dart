abstract class PaymentCollectionRepositoryInterface {
  Future getPaymentCollectionUrl(
    String amount,
    String name,
    String phone,
    String email,
    String desc,
      String charge
  );
  Future getReports({String searchValue = ''});
}
