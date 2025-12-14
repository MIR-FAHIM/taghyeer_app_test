class ApiClient {
  String api_token = '';
  static const String baseUrl = 'https://shl.com.bd/';
  static const String v3baseUrl = 'https://shl.com.bd/api/appapi/v3';
  // 'http://103.219.160.237/paystationnew/public/';
  // 'http://103.219.160.235:8989/paystation/public/';
  static const String login = '${baseUrl}api/ApiLogin';
  static const String appInfo =
      'https://shl.com.bd/api/appapi/appUpdateCheck/merchant/';
  static const String loginWithImei = '${baseUrl}api/appapi/login';
  static const String registration = '${baseUrl}api/appapi/agent-registration';
  static const String uploadNidImage = '${baseUrl}api/appapi/upload-nid-image';
  static const String updatePass = '${baseUrl}api/appapi/update-password';
  static const String numberDuplicacyCheck =
      '${baseUrl}api/appapi/numberDuplicacyCheck';
  static const String otpSend = '${baseUrl}api/appapi/sendOTP';
  static const String verifyOTP = '${baseUrl}api/appapi/OTPVerify';
  static const String verifyOTPwithNID =
      '${baseUrl}api/appapi/check-otp-nid-dob';
  static const String businessType = '${baseUrl}api/appapi/businessType';
  static const String operators = '${baseUrl}api/appapi/operator-list';
  static const String refreshToken = '$v3baseUrl/refresh-token';
  static const String rtnBankList = '${baseUrl}api/appapi/bankListRTN';
  static const String v3logOut = '$v3baseUrl/logout';
  static const String rtnHistory =
      'https://merchant.paystation.com.bd/api/appapi/rtn-deposit-history/';
  //emi
  static const String emiBankList = '${baseUrl}api/appapi/emi/bank-list';
  static const String emiBankTenure = '${baseUrl}api/appapi/emi/tenure-list';
  static const String emiBankCalculatorTenure =
      'https://merchant.paystation.com.bd/api/appapi/getTenure';
  static const String emiRate = '${baseUrl}api/appapi/emi/tenure-rate';
  static const String calculateEmi = '${baseUrl}api/appapi/emi/calculate';
  static const String calculatorEMI =
      'https://merchant.paystation.com.bd/api/appapi/getGatewayChargeAmount';
  static const String emiPayLink = '${baseUrl}api/appapi/emi/payment-link';
  static const String createBanglaQR = '${baseUrl}api/appapi/mybanglaqr/';

  static const String newEmiPayLink =
      'https://merchant.paystation.com.bd/api/appapi/emi-payment-link/save';
  static const String balanceCheck = '$v3baseUrl/customer-balance-check';
  static const String recharge = '$v3baseUrl/recharge';
  static const String hotline = '${baseUrl}api/appapi/hotline-information';
  static const String getRtnMerchantList =
      'https://admin.paystation.com.bd/api/appapi/rtn-merchants';
  static const String packages = '${baseUrl}api/appapi/offer-list-post';
  static const String advertisementBanner =
      '$v3baseUrl/advertise-images';
  static const String rechargeReport = '$v3baseUrl/reschargeHistory';
  static const String detailsPgwReportUrl = '$v3baseUrl/trx-history';

  static const String amountOffer = '${baseUrl}api/appapi/offer-list-all/';
  static const String cashbackOffer = '${baseUrl}api/appapi/cashback-offer';
  static const String pinChange = '$v3baseUrl/pin-change';
  static const String addBenificiary = '$v3baseUrl/addBenificiary';
  static const String getBenificiaryInfo = '$v3baseUrl/getBenificiaryInfo/';
  static const String getMyBenificiary = '$v3baseUrl/myBenificiaryList';
  static const String balanceTransferBenificiary =
      '$v3baseUrl/beneficiary-transfer';

  static const String forgetPassword = '${baseUrl}api/appapi/save-new-password';

  static const String commisionCheck = '$v3baseUrl/commission-check';

  static const String deviceToken = '${baseUrl}api/appapi/registerFcmToken/';
  static const String notifications = '${baseUrl}api/appapi/myNotifications';
  static const String transactionType =
      '${baseUrl}api/appapi/transaction-type-list';
  static const String transactionReport =
      '${baseUrl}api/appapi/transaction-report';
  static const String paymentCollectionHistory =
      '$v3baseUrl/payment-collection-history';
  static const String dashboardData = '$v3baseUrl/dashboard-information';
  static const String bankList = '${baseUrl}api/appapi/bank-list/';
  static const String bankInfoSave = '$v3baseUrl/save-bank-information';
  static const String updateBankInfo = '$v3baseUrl/update-bank-information';
  static const String deleteBankInfo = '$v3baseUrl/delete-bank-information';
  static const String uploadOrgImage = '${baseUrl}api/appapi/upload-org-image';
  static const String getBankInformation = '$v3baseUrl/get-bank-information';

  static const String withdrawMoneyApi =
      '$v3baseUrl/withdraw-request';
  static const String appFeaturePermissionOnCustomer =
      '$v3baseUrl/checkDisabledServiceCustomer';
  static const String getPermissionData =
      '$v3baseUrl/checkDisabledServiceByAcc';
  static const String withdrawHistory = '$v3baseUrl/withdraw-history';
  static const String moneyTransfer =
      '$v3baseUrl/mbanking/money-transfer';
  static const String moneyWithdrawMfs =
      '$v3baseUrl/mbanking/money-withdraw';
  static const String paymentCollectionUrl =
      '$v3baseUrl/payment-collection';

  static const String divisionUrl = '${baseUrl}api/appapi/divisions';

  static const String districtUrl = '${baseUrl}api/appapi/districts';

  static const String thanaUrl = '${baseUrl}api/appapi/upazilas';

  static const String unionUrl = '${baseUrl}api/appapi/unions';

  static const String saveInfo =
      '${baseUrl}api/appapi/save-account-information';

  static const String accountInfo = '$v3baseUrl/account-information';

  static const String dailyReport = '$v3baseUrl/daily-report';
  static const String serviceFee =
      '${baseUrl}api/appapi/preview/service-fee-types';
  static const String registartionPaymentinfo =
      '${baseUrl}api/appapi/online-registration-information';
  static const String regPaymentUrl =
      '${baseUrl}api/appapi/online-registration-fee-collection';

  static const String duplicateNIDCheck =
      '${baseUrl}api/appapi/check-duplicate-nid';

  static const String districtType = '${baseUrl}api/appapi/districts2';

  static const String thanaUrlType = '${baseUrl}api/appapi/upazilas2';

  static const String unionUrlType = '${baseUrl}api/appapi/unions2';
  static const String billHistory =
      '$v3baseUrl/billpay/bill-payment-history';

  static const String billDetails =
      '$v3baseUrl/billpay/bill-payment-receipt';
  static const String favouriteBiller =
      '$v3baseUrl/get-favourite-biller';

  static const String deleteFavouriteBiller =
      '$v3baseUrl/remove-favourite-biller';
  static const String mfsPaymentType =
      '${baseUrl}api/appapi/payment-method-list';
  static const String balanceAddpaymentURL =
      '$v3baseUrl/payment-collection';

  static const String transactionVerifyPaymentMethod =
      '${baseUrl}api/appapi/payment-method-list';

  static const String transactionVerify =
      '${baseUrl}api/appapi/transactionVeifyByTrxId';

  static const String billlist = '${baseUrl}api/appapi/billpay/bill-type';
  static const String productByBarcode = '${baseUrl}public/api/appapi/itemList';

  static const String salePlaceOrder = '${baseUrl}public/api/appapi/sell';

  static const String buyPlaceOrder = '${baseUrl}public/api/appapi/buy';

  static const String expensesHistory =
      '${baseUrl}public/api/appapi/expenseGroupBy';

  static const String expensesDetailsByHead =
      '${baseUrl}public/api/appapi/expenseHistory';

  static const String expensesDelete =
      '${baseUrl}public/api/appapi/deleteExpense';

  static const String addNewExpenses = '${baseUrl}public/api/appapi/addExpense';

  static const String addExpenseHead =
      '${baseUrl}public/api/appapi/addExpenseHead';

  static const String expenseHeadList =
      '${baseUrl}public/api/appapi/getData/bs_expense_head';

  static const String buysellReport = '${baseUrl}public/api/appapi/todaysInfo';

  static const String customerlist =
      '${baseUrl}api/appapi/getData/bs_customer/1/0';
  static const String vendorlist = '${baseUrl}api/appapi/getData/bs_vendor';

  static const String addCustomer =
      '${baseUrl}public/api/appapi/addEditCustomer';

  static const String addVendor = '${baseUrl}public/api/appapi/addEditVendor';

  static const String productList = '${baseUrl}public/api/appapi/itemList';
  // package https://shl.com.bd/api/appapi/agent/v2/packages
  static const String packageList = '${baseUrl}api/appapi/agent/v2/packages';
  static const String currentPackage =
      '${baseUrl}api/appapi/agent/v2/packages/mypackage';
  static const String getPopUpImageNotification =
      '${baseUrl}api/appapi/notification/getInAppNotif/';
  static const String buyPackage =
      '${baseUrl}api/appapi/agent/v2/package/purchase';

  static const String categories =
      '${baseUrl}public/api/appapi/getData/bs_cat/1/0';
  static const String addProduct = '${baseUrl}public/api/appapi/addEditItem';

  static const String subCategories = '${baseUrl}public/api/appapi/subCats/';

  //due management
  static const String addCustomerForDue =
      '${baseUrl}public/api/appapi/customer/add';
  static const String getCustomerForDue =
      '${baseUrl}public/api/appapi/customer/list';
  static const String deleteCustomerForDue =
      '${baseUrl}public/api/appapi/customer/delete/4';
  static const String updateCustomerForDue =
      '${baseUrl}public/api/appapi/customer/update/4';
  static const String addDueAmountForCustomer =
      '${baseUrl}public/api/appapi/customer/due/add';
  static const String dueSummary =
      '${baseUrl}public/api/appapi/report/due-summary';
  static const String dueByCustomer =
      '${baseUrl}public/api/appapi/due/by-customer/';
  static const String dueByDate =
      '${baseUrl}public/api/appapi/due/list-by-date';
  static const String generateDuePaymentSmsLink =
      '${baseUrl}public/api/appapi/due/generate-payment-link-sms-due';
  static const String duePaymentHistory =
      '${baseUrl}public/api/appapi/due/due-payment-history';
  static const String makeDuePaymentShare =
      '${baseUrl}public/api/appapi/due/generate-payment-link-sms-due';
  static const String smsHistoryDue =
      '${baseUrl}public/api/appapi/due-sms-history/7/6054/2025-01-01/2025-09-01';
  static const String dueUpdate = '${baseUrl}public/api/appapi/due/update/';
  static const String merchantPGWHistory =
      'https://api.paystation.com.bd/pgw/merchant-payment-history';

  // curl --location 'https://api.paystation.com.bd/merchant-payment-history' \
  // --header 'token: VLoob2vyTlUqNdO4' \
  // --form 'acc_no="6740"'
}
