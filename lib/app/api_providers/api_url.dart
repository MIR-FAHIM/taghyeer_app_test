class ApiClient {
  String api_token = '';
  static const String baseUrl = 'https://shl.com.bd/';
  // 'http://103.219.160.237/paystationnew/public/';
  // 'http://103.219.160.235:8989/paystation/public/';
  static const String login = '${baseUrl}api/ApiLogin';
  static const String appInfo = 'https://shl.com.bd/api/appapi/appUpdateCheck/merchant/';
  static const String loginWithImei = '${baseUrl}api/appapi/login';
  static const String registration = '${baseUrl}api/appapi/agent-registration';
  static const String numberDuplicacyCheck = '${baseUrl}api/appapi/numberDuplicacyCheck';
  static const String otpSend = '${baseUrl}api/appapi/sendOTP';
  static const String verifyOTP = '${baseUrl}api/appapi/OTPVerify';
  static const String verifyOTPwithNID = '${baseUrl}api/appapi/check-otp-nid-dob';

  static const String businessType = '${baseUrl}api/appapi/businessType';

  static const String operators = '${baseUrl}api/appapi/operator-list';
  //emi
  static const String emiBankList = '${baseUrl}api/appapi/emi/bank-list';
  static const String emiBankTenure = '${baseUrl}api/appapi/emi/tenure-list';
  static const String emiBankCalculatorTenure = 'http://merchant.paystation.com.bd/api/appapi/getTenure';
  static const String emiRate = '${baseUrl}api/appapi/emi/tenure-rate';
  static const String calculateEmi = '${baseUrl}api/appapi/emi/calculate';
  static const String calculatorEMI = 'https://merchant.paystation.com.bd/api/appapi/getGatewayChargeAmount';
  static const String emiPayLink = '${baseUrl}api/appapi/emi/payment-link';


  // static const String nidVerification =
  //     'https://api.porichoybd.com/api/Kyc/test-nid-person-values';

  // static const String nidVerification =
  // 'https://api.porichoybd.com/api/Kyc/test-nid-person-values';

  static const String balanceCheck = '${baseUrl}api/appapi/customer-balance-check';

  static const String recharge = '${baseUrl}api/appapi/recharge';

  static const String hotline = '${baseUrl}api/appapi/hotline-information';

  static const String packages = '${baseUrl}api/appapi/offer-list-post';
  static const String advertisementBanner = '${baseUrl}api/appapi/advertise-images';

  static const String rechargeReport = '${baseUrl}api/appapi/reschargeHistory';

  // static const String paymentCollectionHistory = 'https://shl.com.bd/api/appapi/payment-collection-history';

  static const String amountOffer = '${baseUrl}api/appapi/offer-list-all/';
  static const String cashbackOffer = '${baseUrl}api/appapi/cashback-offer';
  static const String pinChange = '${baseUrl}api/appapi/pin-change';

  static const String forgetPassword = '${baseUrl}api/appapi/save-new-password';

  static const String commisionCheck = '${baseUrl}api/appapi/commission-check';

  static const String deviceToken = '${baseUrl}api/appapi/registerFcmToken/';

  static const String notifications = '${baseUrl}api/appapi/myNotifications';

  static const String transactionType = '${baseUrl}api/appapi/transaction-type-list';

  static const String transactionReport = '${baseUrl}api/appapi/transaction-report';

  static const String paymentCollectionHistory = '${baseUrl}api/appapi/payment-collection-history';

  static const String dashboardData = '${baseUrl}api/appapi/dashboard-information';

  static const String bankList = '${baseUrl}api/appapi/bank-list/';

  static const String bankInfoSave = '${baseUrl}api/appapi/save-bank-information';
  static const String updateBankInfo = '${baseUrl}api/appapi/update-bank-information';
  static const String deleteBankInfo = '${baseUrl}api/appapi/delete-bank-information';
  static const String uploadOrgImage = '${baseUrl}api/appapi/upload-org-image';

  static const String getBankInformation = '${baseUrl}api/appapi/get-bank-information';

  static const String withdrawMoneyApi = '${baseUrl}api/appapi/withdraw-request';

  static const String withdrawHistory = '${baseUrl}api/appapi/withdraw-history';
  static const String moneyTransfer = '${baseUrl}api/appapi/mbanking/money-transfer';
  static const String paymentCollectionUrl = '${baseUrl}api/appapi/payment-collection';

  static const String divisionUrl = '${baseUrl}api/appapi/divisions';

  static const String districtUrl = '${baseUrl}api/appapi/districts';

  static const String thanaUrl = '${baseUrl}api/appapi/upazilas';

  static const String unionUrl = '${baseUrl}api/appapi/unions';

  static const String saveInfo = '${baseUrl}api/appapi/save-account-information';

  static const String accountInfo = '${baseUrl}api/appapi/account-information';

  static const String dailyReport = '${baseUrl}api/appapi/daily-report';
  static const String serviceFee = '${baseUrl}api/appapi/preview/service-fee-types';
  static const String registartionPaymentinfo = '${baseUrl}api/appapi/online-registration-information';
  static const String regPaymentUrl = '${baseUrl}api/appapi/online-registration-fee-collection';

  static const String duplicateNIDCheck = '${baseUrl}api/appapi/check-duplicate-nid';

  static const String districtType = '${baseUrl}api/appapi/districts2';

  static const String thanaUrlType = '${baseUrl}api/appapi/upazilas2';

  static const String unionUrlType = '${baseUrl}api/appapi/unions2';
  static const String billHistory = '${baseUrl}api/appapi/billpay/bill-payment-history';

  static const String billDetails = '${baseUrl}api/appapi/billpay/bill-payment-receipt';
  static const String favouriteBiller = '${baseUrl}api/appapi/get-favourite-biller';

  static const String deleteFavouriteBiller = '${baseUrl}api/appapi/remove-favourite-biller';
  static const String mfsPaymentType = '${baseUrl}api/appapi/payment-method-list';
  static const String balanceAddpaymentURL = '${baseUrl}api/appapi/payment-collection';

  static const String transactionVerifyPaymentMethod = '${baseUrl}api/appapi/payment-method-list';

  static const String transactionVerify = '${baseUrl}api/appapi/transactionVeifyByTrxId';

  static const String billlist = '${baseUrl}api/appapi/billpay/bill-type';
}
