import 'package:get/get.dart';
import 'package:paystation/app/modules/Due/Binding/due_dashboard_binding.dart';
import 'package:paystation/app/modules/Due/due_dashboard.dart';
import 'package:paystation/app/modules/Due/due_details.dart';
import 'package:paystation/app/modules/Due/due_paid_history.dart';
import 'package:paystation/app/modules/Due/due_payment_history.dart';
import 'package:paystation/app/modules/Due/one_month_due_report.dart';
import 'package:paystation/app/modules/Due/single_customer_due.dart';
import 'package:paystation/app/modules/Due/view/navana/company_list.dart';
import 'package:paystation/app/modules/Due/view/navana/due_list.dart';
import 'package:paystation/app/modules/Due/view/navana/navana_history.dart';
import 'package:paystation/app/modules/EMI/binding/emi_binding.dart';
import 'package:paystation/app/modules/EMI/view/emi_calculator.dart';
import 'package:paystation/app/modules/EMI/view/emi_details.dart';
import 'package:paystation/app/modules/Sales/Buy/add_new_product.dart';
//import 'package:paystation/app/modules/Sales/Due/due_dashboard.dart';
import 'package:paystation/app/modules/Sales/add_new_expenses/bindings/add_new_expenses_binding.dart';
import 'package:paystation/app/modules/Sales/add_new_expenses/views/add_new_expenses_view.dart';
import 'package:paystation/app/modules/Sales/add_product/bindings/add_product_binding.dart';
import 'package:paystation/app/modules/Sales/add_product/views/add_product_view.dart';
import 'package:paystation/app/modules/Sales/buy_product/bindings/buy_product_binding.dart';
import 'package:paystation/app/modules/Sales/buy_product/views/buy_product_view.dart';
import 'package:paystation/app/modules/Sales/customer_add/bindings/customer_add_binding.dart';
import 'package:paystation/app/modules/Sales/customer_add/views/customer_add_view.dart';
import 'package:paystation/app/modules/Sales/customers/bindings/customers_binding.dart';
import 'package:paystation/app/modules/Sales/customers/views/customers_view.dart';
import 'package:paystation/app/modules/Sales/due_report/bindings/due_report_binding.dart';
import 'package:paystation/app/modules/Sales/due_report/views/due_report_view.dart';
import 'package:paystation/app/modules/Sales/expenses_details_by_head/bindings/expenses_details_by_head_binding.dart';
import 'package:paystation/app/modules/Sales/expenses_details_by_head/views/expenses_details_by_head_view.dart';
import 'package:paystation/app/modules/Sales/expenses_report/bindings/expenses_report_binding.dart';
import 'package:paystation/app/modules/Sales/expenses_report/views/expenses_report_view.dart';
import 'package:paystation/app/modules/Sales/fast_sales_details/bindings/fast_sales_details_binding.dart';
import 'package:paystation/app/modules/Sales/fast_sales_details/views/fast_sales_details_view.dart';
import 'package:paystation/app/modules/Sales/previous_due/bindings/previous_due_binding.dart';
import 'package:paystation/app/modules/Sales/previous_due/views/previous_due_view.dart';
import 'package:paystation/app/modules/Sales/product_details/bindings/product_details_binding.dart';
import 'package:paystation/app/modules/Sales/product_details/views/product_details_view.dart';
import 'package:paystation/app/modules/Sales/product_list_for_buy/bindings/product_list_for_buy_binding.dart';
import 'package:paystation/app/modules/Sales/product_list_for_buy/views/product_list_for_buy_view.dart';
import 'package:paystation/app/modules/Sales/sale_now/bindings/sale_now_binding.dart';
import 'package:paystation/app/modules/Sales/sale_now/views/sale_now_view.dart';
import 'package:paystation/app/modules/Sales/sms/bindings/sms_bindings.dart';
import 'package:paystation/app/modules/Sales/sms/view/sms_view.dart';
import 'package:paystation/app/modules/Sales/vendor_add/bindings/vendor_add_binding.dart';
import 'package:paystation/app/modules/Sales/vendor_add/views/vendor_add_view.dart';
import 'package:paystation/app/modules/Sales/vendors/bindings/vendors_binding.dart';
import 'package:paystation/app/modules/Sales/vendors/views/vendors_view.dart';
import 'package:paystation/app/modules/auth/change_password/bindings/change_password_binding.dart';
import 'package:paystation/app/modules/auth/change_password/views/change_password_view.dart';
import 'package:paystation/app/modules/auth/checkPhoneNumber/bindings/check_phone_number_binding.dart';
import 'package:paystation/app/modules/auth/checkPhoneNumber/views/check_phone_number_view.dart';
import 'package:paystation/app/modules/auth/checkPhoneNumber/views/terms_condition.dart';
import 'package:paystation/app/modules/auth/forget_password_new/bindings/forget_password_binding.dart';
import 'package:paystation/app/modules/auth/forget_password_new/views/forget_password_view.dart';
import 'package:paystation/app/modules/auth/local_auth/binding/local_auth_binding.dart';
import 'package:paystation/app/modules/auth/local_auth/view/local_auth_view.dart';
import 'package:paystation/app/modules/auth/login/bindings/login_binding.dart';

import 'package:paystation/app/modules/auth/login/views/login_view.dart';
import 'package:paystation/app/modules/auth/register_by_password/add_password.dart';
import 'package:paystation/app/modules/auth/register_by_password/nid_info_reg.dart';
import 'package:paystation/app/modules/auth/register_by_password/nid_upload_reg.dart';
import 'package:paystation/app/modules/auth/signup/bindings/signup_binding.dart';
import 'package:paystation/app/modules/auth/signup/views/signup_view.dart';
import 'package:paystation/app/modules/auth/signup/views/start_after_registration.dart';
import 'package:paystation/app/modules/bank_information/views/change_bank_info.dart';
import 'package:paystation/app/modules/bank_information/views/change_mobile_info.dart';
import 'package:paystation/app/modules/benificiary/binding/benificiary_binding.dart';
import 'package:paystation/app/modules/benificiary/view/benificiary_tab.dart';
import 'package:paystation/app/modules/bill_payment/views/akash/akash_form.dart';
import 'package:paystation/app/modules/bill_payment/views/akash/binding/akash_payment_binding.dart';
import 'package:paystation/app/modules/bill_payment/views/bill_pay_web.dart';
import 'package:paystation/app/modules/bill_payment/views/electricity/Nesco/nesco_form.dart';
import 'package:paystation/app/modules/bill_payment/views/electricity/Nesco/nesco_postpaid_view.dart';
import 'package:paystation/app/modules/bill_payment/views/electricity/bpdb/bpdb_prepaid_bill_view.dart';
import 'package:paystation/app/modules/bill_payment/views/electricity/bpdb/bpdb_prepaid_form_view.dart';
import 'package:paystation/app/modules/bill_payment/views/electricity/reb/reb_post_bill_view.dart';
import 'package:paystation/app/modules/bill_payment/views/electricity/reb/reb_post_form.dart';
import 'package:paystation/app/modules/daily_report/views/report_details.dart';

import 'package:paystation/app/modules/notification_list/bindings/notification_list_binding.dart';
import 'package:paystation/app/modules/notification_list/views/notification_list_view.dart';
import 'package:paystation/app/modules/payment_collection_history/bindings/payment_collection_history_binding.dart';
import 'package:paystation/app/modules/payment_collection_history/views/payment_collection_history_view.dart';
import 'package:paystation/app/modules/qr/bindings/qr_binding.dart';
import 'package:paystation/app/modules/qr/view/qr_screen.dart';
import 'package:paystation/app/modules/qr/view/qr_tab_screen.dart';
import 'package:paystation/app/modules/recharge/views/paymnet_failed_web.dart';
import 'package:paystation/app/modules/recharge/views/recharge_failed_web.dart';
import 'package:paystation/app/modules/recharge/widgets/recharge_web_view.dart';
import 'package:paystation/app/modules/rtn/binding/rtn_binding.dart';
import 'package:paystation/app/modules/rtn/view/merchant_list.dart';
import 'package:paystation/app/modules/rtn/view/rtn_bank_list.dart';
import 'package:paystation/app/modules/rtn/view/rtn_history.dart';
import 'package:paystation/app/modules/rtn/view/rtn_preview.dart';
import 'package:paystation/app/modules/transaction_history/views/pgw_transaction.dart';

import 'package:paystation/app/modules/withdraw/views/change_account_view.dart';
import 'package:paystation/app/modules/withdraw/views/failed_page_transfer.dart';
import 'package:paystation/app/modules/withdraw_history/bindings/withdraw_history_binding.dart';
import 'package:paystation/app/modules/withdraw_history/views/withdraw_history_view.dart';

import '../Page/Transaction_successful.dart';
import '../Page/fast_sale_view.dart';
import '../Page/sale_payment_system.dart';

import '../modules/EMI/view/create_emi.dart';

import '../modules/Sales/bindings/sales_binding.dart';
import '../modules/Sales/expense/add_new_expense.dart';
import '../modules/Sales/views/sales_view.dart';

import '../modules/account_setting/bindings/account_setting_binding.dart';
import '../modules/account_setting/views/account_setting_view.dart';
import '../modules/add_balance/bindings/add_balance_binding.dart';
import '../modules/add_balance/views/add_balance_dashboard_view.dart';
import '../modules/add_balance/views/add_balance_form_view.dart';
import '../modules/bank_information/bindings/bank_information_binding.dart';
import '../modules/bank_information/views/bank_information_view.dart';
import '../modules/bank_information/views/mobile_bank_info.dart';
import '../modules/bill_details/bindings/bill_details_binding.dart';
import '../modules/bill_details/views/bill_details_view.dart';
import '../modules/bill_payment/bindings/bill_payment_binding.dart';
import '../modules/bill_payment/views/Water/dhaka_wasa_form_view.dart';
import '../modules/bill_payment/views/bill_payment_view.dart';
import '../modules/bill_payment/views/biller_list.dart';
import '../modules/bill_payment/views/biller_list_gas.dart';
import '../modules/bill_payment/views/biller_list_water.dart';
import '../modules/bill_payment/views/electricity/WestZone_Postpaid/westzone_postpaid_bill_view.dart';
import '../modules/bill_payment/views/electricity/WestZone_Postpaid/westzone_postpaid_form_view.dart';
import '../modules/bill_payment/views/electricity/desco-prepaid/desco_prepaid_bill_view.dart';
import '../modules/bill_payment/views/electricity/desco-prepaid/desco_prepaid_form_view.dart';
import '../modules/bill_payment/views/electricity/desco_postpaid_bill_view.dart';
import '../modules/bill_payment/views/electricity/desco_postpaid_form_view.dart';
import '../modules/bill_payment/views/electricity/dpdc_postpaid_bill_view.dart';
import '../modules/bill_payment/views/electricity/dpdc_postpaid_form_view.dart';
import '../modules/billpay_report/bindings/billpay_report_binding.dart';
import '../modules/billpay_report/views/billpay_report_view.dart';

import '../modules/daily_report/bindings/daily_report_binding.dart';
import '../modules/daily_report/views/daily_report_view.dart';
import '../modules/eTicket/bindings/e_ticket_binding.dart';
import '../modules/eTicket/views/e_ticket_view.dart';

import '../modules/forgetPassWtihOTP/bindings/forget_pass_o_t_p_binding.dart';
import '../modules/forgetPassWtihOTP/views/forget_pass_wtih_o_t_p_view.dart';

import '../modules/home/bindings/home_binding.dart';
import '../modules/home/views/home_view.dart';
import '../modules/hotline/bindings/hotline_binding.dart';
import '../modules/hotline/views/hotline_view.dart';
import '../modules/inbox/bindings/inbox_binding.dart';
import '../modules/inbox/views/inbox_view.dart';

import '../modules/notifications/notifications_view.dart';
import '../modules/offer/bindings/offer_binding.dart';
import '../modules/offer/views/offer_view.dart';
import '../modules/payment_collection/bindings/payment_collection_binding.dart';
import '../modules/payment_collection/views/link_share_view.dart';
import '../modules/payment_collection/views/make_bill_for_payment.dart';
import '../modules/payment_collection/views/payment_collection_bank_selection_view.dart';
import '../modules/payment_collection/views/payment_collection_tab_view.dart';
import '../modules/payment_collection/views/payment_collection_view.dart';
import '../modules/phoneVerificationWtihOTP/bindings/phone_verification_wtih_o_t_p_binding.dart';
import '../modules/phoneVerificationWtihOTP/views/phone_verification_wtih_o_t_p_view.dart';
import '../modules/recharge/bindings/recharge_binding.dart';
import '../modules/recharge/views/pin_code_view.dart';
import '../modules/recharge/views/recharge_success.dart';
import '../modules/recharge/views/recharge_view.dart';
import '../modules/recharge_report/bindings/recharge_report_binding.dart';
import '../modules/recharge_report/views/recharge_report_view.dart';
import '../modules/recharge_report_number_check/bindings/number_check_binding.dart';
import '../modules/recharge_report_number_check/views/number_check_view.dart';
import '../modules/root/bindings/root_binding.dart';
import '../modules/root/views/root_view.dart';
import '../modules/settings/bindings/settings_binding.dart';
import '../modules/settings/views/settings_view.dart';
import '../modules/signup_service_fee/bindings/signup_service_fee_binding.dart';
import '../modules/signup_service_fee/views/signup_service_fee_view.dart';
import '../modules/signup_service_fee_confirm/bindings/signup_service_fee_confirm_binding.dart';
import '../modules/signup_service_fee_confirm/views/signup_service_fee_confirm_view.dart';
import '../modules/splashscreen/bindings/splashscreen_binding.dart';
import '../modules/splashscreen/views/splashscreen_view.dart';
import '../modules/transaction_charge/bindings/transaction_charge_binding.dart';
import '../modules/transaction_charge/views/transaction_charge_view.dart';
import '../modules/transaction_history/bindings/transaction_history_binding.dart';
import '../modules/transaction_history/views/transaction_history_view.dart';
import '../modules/webview/bindings/webview_binding.dart';
import '../modules/webview/views/webview_view.dart';
import '../modules/welcome/bindings/welcome_binding.dart';
import '../modules/welcome/views/welcome_view.dart';
import '../modules/withdraw/bindings/withdraw_binding.dart';
import '../modules/withdraw/views/bank_view.dart';
import '../modules/withdraw/views/mobile_bank_view.dart';
import '../modules/withdraw/views/successful_view.dart';
import '../modules/withdraw/views/withdraw_amount.dart';
import '../modules/withdraw/views/withdraw_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.SPLASHSCREEN;
  // static const INITIAL = Routes.Transaction_Successful;

  static final routes = [
    GetPage(
      name: _Paths.HOME,
      page: () => HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: _Paths.LOGIN,
      page: () => LoginView(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: _Paths.SIGNUP,
      page: () => SignupView(),
      binding: SignupBinding(),
    ),
    GetPage(
      name: _Paths.START_AFTER_REGISTRATION,
      page: () => StartAfterRegistrationComplete(),
      binding: SignupBinding(),
    ),
    GetPage(
      name: _Paths.ROOT,
      page: () => RootView(),
      binding: RootBinding(),
    ),

    GetPage(
      name: _Paths.QRTAB,
      page: () => QrTabPage(),
      binding: QRBinding(),
    ),
    GetPage(
      name: _Paths.SPLASHSCREEN,
      page: () => SplashscreenView(),
      binding: SplashscreenBinding(),
    ),

    GetPage(
      name: _Paths.LOCALAUTH,
      page: () => LocalAuthScreen(),
      binding: LocalAuthBinding(),
    ),
    GetPage(
      name: _Paths.WELCOME,
      page: () => WelcomeView(),
      binding: WelcomeBinding(),
    ),
    GetPage(
      name: _Paths.RECHARGE,
      page: () => RechargeView(),
      binding: RechargeBinding(),
    ),
    GetPage(
      name: _Paths.RECHARGEPIN,
      page: () => RechargePINView(),
      binding: RechargeBinding(),
    ),
    GetPage(
      name: _Paths.RECHARGESUCCESS,
      page: () => RechargeSuccessView(),
      binding: RechargeBinding(),
    ),

    GetPage(
      name: _Paths.PAYMENTFAILEDVIEW,
      page: () => PaymentFailedView(),
      binding: RechargeBinding(),
    ),
    GetPage(
      name: _Paths.PAYMENT_COLLECTION,
      page: () => PaymentCollectionView(),
      binding: PaymentCollectionBinding(),
    ),
    GetPage(
      name: _Paths.MAKE_BILL_FOR_PAYMENT_COLLECTION,
      page: () => MakeBillPaymentCollectionView(),
      binding: PaymentCollectionBinding(),
    ),
    GetPage(
      name: _Paths.LINK_SHARE_FOR_PAYMENT_COLLECTION,
      page: () => ShareLinkPaymentCollectionView(),
      binding: PaymentCollectionBinding(),
    ),
    GetPage(
      name: _Paths.PAYMENT_COLLECTION_BANK_SELECT,
      page: () => PaymentCollectionBankSelectionView(),
      binding: PaymentCollectionBinding(),
    ),
    GetPage(
      name: _Paths.Transaction_Successful,
      page: () => TransactionSuccessful(),
      binding: BillPaymentBinding(),
    ),
    GetPage(
      name: _Paths.BILL_PAYMENT,
      page: () => BillPaymentView(),
      binding: BillPaymentBinding(),
    ),
    GetPage(
      name: _Paths.Biller_List_View,
      page: () => BillerList(),
      binding: BillPaymentBinding(),
    ),
    GetPage(
      name: _Paths.Water_Biller_List_View,
      page: () => WaterBillerList(),
      binding: BillPaymentBinding(),
    ),
    GetPage(
      name: _Paths.Gas_Biller_List_View,
      page: () => GasBillerList(),
      binding: BillPaymentBinding(),
    ),
    GetPage(
      name: _Paths.Desco_Postpaid_Billview,
      page: () => DescoPostpaidBillView(),
      binding: BillPaymentBinding(),
    ),
    GetPage(
      name: _Paths.Desco_Postpaid_List_View,
      page: () => DescoPostpaidFormView(),
      binding: BillPaymentBinding(),
    ),
    GetPage(
      name: _Paths.DPDC_Postpaid_From_View,
      page: () => DPDCPostpaidFormView(),
      binding: BillPaymentBinding(),
    ),
    GetPage(
      name: _Paths.Desco_Prepaid_From_View,
      page: () => DescoPrepaidFormView(),
      binding: BillPaymentBinding(),
    ),
    GetPage(
      name: _Paths.DPDC_Postpaid_Billview,
      page: () => DPDCPostpaidBillView(),
      binding: BillPaymentBinding(),
    ),
    GetPage(
      name: _Paths.Add_New_Product,
      page: () => AddNewProduct(),
      binding: SignupBinding(),
    ),
    GetPage(
      name: _Paths.Add_New_Expense,
      page: () => AddNewExpense(),
      binding: SignupBinding(),
    ),
    GetPage(
      name: _Paths.Westzone_Postpaid_From_View,
      page: () => WestZonePostpaidFormView(),
      binding: BillPaymentBinding(),
    ),
    GetPage(
      name: _Paths.Westzone_Postpaid_Bill_View,
      page: () => WestZonePostpaidBillView(),
      binding: BillPaymentBinding(),
    ),
    GetPage(
      name: _Paths.Dhaka_Wasa_From_View,
      page: () => DhakaWasaFormView(),
      binding: BillPaymentBinding(),
    ),
    GetPage(
      name: _Paths.BILLPAYWEB,
      page: () => BillPayWebviewView(),
      binding: WebviewBinding(),
    ),
GetPage(
      name: _Paths.SINGLECUSTOMERDUE,
      page: () => SingleCustomerDue(),
      binding: DueDashboardBinding(),
    ),
GetPage(
      name: _Paths.ONEMONTHDUE,
      page: () => OneMonthReport(),
      binding: DueDashboardBinding(),
    ),

    GetPage(
      name: _Paths.BPDBBILLVIEW,
      page: () => BPDBPrepaidBillView(),
      binding: BillPaymentBinding(),
    ),
    GetPage(
      name: _Paths.BPDBFORMVIEW,
      page: () => BPDBPrepaidFormView(),
      binding: BillPaymentBinding(),
    ),
    GetPage(
      name: _Paths.akash_From_View,
      page: () => AkashFormView(),
      binding: AkashBillPaymentBinding(),
    ),
    // GetPage(
    //   name: _Paths.ELECTRICITY_BILL,
    //   page: () => ElectricityBillView(),
    //   binding: BillPaymentBinding(),
    // ),
    // GetPage(
    //   name: _Paths.ELECTRICITY_BILL_FORM,
    //   page: () => ElectricityBillFormView(),
    //   binding: BillPaymentBinding(),
    // ),
    // GetPage(
    //   name: _Paths.WATER_BILL,
    //   page: () => WaterBillView(),
    //   binding: BillPaymentBinding(),
    // ),
    // GetPage(
    //   name: _Paths.WATER_BILL_FORM,
    //   page: () => WaterBillFormView(),
    //   binding: BillPaymentBinding(),
    // ),
    // GetPage(
    //   name: _Paths.GAS_BILL,
    //   page: () => GasBillView(),
    //   binding: BillPaymentBinding(),
    // ),
    // GetPage(
    //   name: _Paths.INTERNET_BILL,
    //   page: () => InternetBillView(),
    //   binding: BillPaymentBinding(),
    // ),
    // GetPage(
    //   name: _Paths.INTERNET_BILL_FORM,
    //   page: () => InternetBillFormView(),
    //   binding: BillPaymentBinding(),
    // ),
    // GetPage(
    //   name: _Paths.TELEPHONE_BILL_FORM,
    //   page: () => TelephoneBillFormView(),
    //   binding: BillPaymentBinding(),
    // ),
    // GetPage(
    //   name: _Paths.TELEPHONE_BILL,
    //   page: () => TelephoneBillView(),
    //   binding: BillPaymentBinding(),
    // ),
    // GetPage(
    //   name: _Paths.DTH_BILL,
    //   page: () => DthBillView(),
    //   binding: BillPaymentBinding(),
    // ),
    // GetPage(
    //   name: _Paths.DTH_BILL_FORM,
    //   page: () => DthBillFormView(),
    //   binding: BillPaymentBinding(),
    // ),
    GetPage(
      name: _Paths.SALES,
      page: () => SalesView(),
      binding: SalesBinding(),
    ),
    GetPage(
      name: _Paths.BANK_INFORMATION,
      page: () => BankInformationView(),
      binding: BankInformationBinding(),
    ),
    GetPage(
      name: _Paths.MOBILE_BANK_INFORMATION,
      page: () => MobileBankingInfo(),
      binding: BankInformationBinding(),
    ),
    GetPage(
      name: _Paths.CHANGE_MOBILE_BANK_INFORMATION,
      page: () => ChangeMobileBankingInfo(),
      binding: BankInformationBinding(),
    ),
    GetPage(
      name: _Paths.Reb_Postpaid_Form_View,
      page: () => RebPostpaidFormView(),
      binding: BillPaymentBinding(),
    ),
    GetPage(
      name: _Paths.Reb_Postpaid_Bill_View,
      page: () => RebPostpaidBillView(),
      binding: BillPaymentBinding(),
    ),
    GetPage(
      name: _Paths.nesco_From_View,
      page: () => NescoPostpaidFormView(),
      binding: BillPaymentBinding(),
    ),
    GetPage(
      name: _Paths.DESCOPREPAIDDETAILS,
      page: () => DescoPrepaidBillView(),
      binding: BillPaymentBinding(),
    ),
    GetPage(
      name: _Paths.Nesco_Bill_View,
      page: () => NescoPostpaidBillView(),
      binding: BillPaymentBinding(),
    ),
    GetPage(
      name: _Paths.CHANGE_BANK_INFORMATION,
      page: () => ChangeBankInformationView(),
      binding: BankInformationBinding(),
    ),

    GetPage(
      name: _Paths.RTN_MERCHANT,
      page: () => RtnMerchantList(),
      binding: RtnBinding(),
    ),

    GetPage(
      name: _Paths.RTN_HISTORY,
      page: () => RtnHistory(),
      binding: RtnBinding(),
    ),
    GetPage(
      name: _Paths.RTN_BANK_LIST,
      page: () => RtnBankListView(),
      binding: RtnBinding(),
    ),
    GetPage(
      name: _Paths.RTN_PREVIEW,
      page: () => RtnPreview(),
      binding: RtnBinding(),
    ),

    GetPage(
      name: _Paths.WITHDRAW,
      page: () => WithdrawView(),
      binding: WithdrawBinding(),
    ),
    GetPage(
      name: _Paths.MBANKINGFAIL,
      page: () => MBankingFailedView(),
      binding: WithdrawBinding(),
    ),
    GetPage(
      name: _Paths.CHANGEACCOUNT,
      page: () => ChangeAccountView(),
      binding: WithdrawBinding(),
    ),
    GetPage(
      name: _Paths.BANK_FOR_WITHDRAW,
      page: () => BankView(),
      binding: WithdrawBinding(),
    ),
    GetPage(
      name: _Paths.MOBILE_BANK_FOR_WITHDRAW,
      page: () => MobileBankView(),
      binding: WithdrawBinding(),
    ),

    GetPage(
      name: _Paths.WITHDRAW_AMOUNT,
      page: () => WithdrawAmount(),
      binding: WithdrawBinding(),
    ),
    GetPage(
      name: _Paths.WITHDRAW_SUCCESS,
      page: () => WithdrawSuccessView(),
      binding: WithdrawBinding(),
    ),
    GetPage(
      name: _Paths.INBOX,
      page: () => InboxView(),
      binding: InboxBinding(),
    ),
    GetPage(
      name: _Paths.SETTINGS,
      page: () => SettingsView(),
      binding: SettingsBinding(),
    ),
    GetPage(
      name: _Paths.CHECK_PHONE_NUMBER,
      page: () => CheckPhoneNumberView(),
      binding: CheckPhoneNumberBinding(),
    ),
GetPage(
      name: _Paths.ADD_PASS_REG,
      page: () => AddPasswordReg(),
      binding: SignupBinding(),
    ),
GetPage(
      name: _Paths.NID_INFO_REG,
      page: () => NIDInputWidgetReg(),
      binding: SignupBinding(),
    ),

    GetPage(
      name: _Paths.PGW_HISTORY,
      page: () => PgwTransactionHistoryView(),
      binding: TransactionHistoryBinding(),
    ),
GetPage(
      name: _Paths.NID_IMAGE_UPLOAD_REG,
      page: () => NidVerificationWidgetReg(),
      binding: SignupBinding(),
    ),

    GetPage(
      name: _Paths.TERMCONDITION,
      page: () => TermsAndCondition(),
      binding: CheckPhoneNumberBinding(),
    ),
    GetPage(
      name: _Paths.PHONE_VERIFICATION_WTIH_O_T_P,
      page: () => PhoneVerificationWtihOTPView(),
      binding: PhoneVerificationWtihOTPBinding(),
    ),
    GetPage(
      name: _Paths.Forget_pass_otp,
      page: () => ForgetPassWtihOTPView(),
      binding: ForgetPassWtihOTPBinding(),
    ),
    GetPage(
      name: _Paths.CHANGE_PASSWORD,
      page: () => ChangePasswordView(),
      binding: ChangePasswordBinding(),
    ),
    GetPage(
      name: _Paths.CREATEEMI,
      page: () => CreateEMIView(),
      binding: EMIBinding(),
    ),
    GetPage(
      name: _Paths.EMIDETAILS,
      page: () => EMIDetails(),
      binding: EMIBinding(),
    ),
    GetPage(
      name: _Paths.Forget_password,
      page: () => ForgetPasswordView(),
      binding: ForgetPasswordBinding(),
    ),
    GetPage(
      name: _Paths.HOTLINE,
      page: () => HotlineView(),
      binding: HotlineBinding(),
    ),
    GetPage(
      name: _Paths.RECHARGE_REPORT,
      page: () => RechargeReportView(),
      binding: RechargeReportBinding(),
    ),
    GetPage(
      name: _Paths.CALCULATOREMI,
      page: () => EMICalculator(),
      binding: EMIBinding(),
    ),

    GetPage(
      name: _Paths.NAVANADUE,
      page: () => CompanyList(),
      binding: DueDashboardBinding(),
    ),

    GetPage(
      name: _Paths.PAIDDUEHISTORY,
      page: () => DuePaidHistory(),
      binding: DueDashboardBinding(),
    ),

    GetPage(
      name: _Paths.DUEDETAILS,
      page: () => DueDetails(),
      binding: DueDashboardBinding(),
    ),
GetPage(
      name: _Paths.NAVANADUEHISTORY,
      page: () => NavanaDueHistory(),
      binding: DueDashboardBinding(),
    ),

    GetPage(
      name: _Paths.NAVANADUELIST,
      page: () => DueList(),
      binding: DueDashboardBinding(),
    ),
    GetPage(
      name: _Paths.NUMBER_CHECK,
      page: () => NumberCheckView(),
      binding: NumberCheckBinding(),
    ),
    GetPage(
      name: _Paths.E_TICKET,
      page: () => ETicketView(),
      binding: ETicketBinding(),
    ),
    GetPage(
      name: _Paths.RECHARGEWEBVIEW,
      page: () => RechargeWebviewView(),
      binding: WebviewBinding(),
    ),

    GetPage(
      name: _Paths.RECHARGEFAILEDGATEWAY,
      page: () => RechargeFailedGatewayView(),
      binding: RechargeBinding(),
    ),
    GetPage(
      name: _Paths.TRANSACTION_HISTORY,
      page: () => TransactionHistoryView(),
      binding: TransactionHistoryBinding(),
    ),
    GetPage(
      name: _Paths.WEBVIEW,
      page: () => WebviewView(),
      binding: WebviewBinding(),
    ),
    GetPage(
      name: _Paths.ACCOUNT_SETTING,
      page: () => AccountSettingView(),
      binding: AccountSettingBinding(),
    ),
    GetPage(
      name: _Paths.DAILY_REPORT,
      page: () => DetailReportView(),
      binding: DailyReportBinding(),
    ),
    GetPage(
      name: _Paths.FAST_SALE,
      page: () => FastSaleViewScreen(),
      binding: DailyReportBinding(),
    ),
    GetPage(
      name: _Paths.SALE_PAYMENT_SYSTEM,
      page: () => SalePaymentSystem(),
      binding: DailyReportBinding(),
    ),
    GetPage(
      name: _Paths.Due_DashBoard,
      page: () => DueDashboard(),
      binding: DueDashboardBinding(),
    ),

    GetPage(
      name: _Paths.DUEPAYMENTHISTORY,
      page: () => DuePaymentHistory(),
      binding: DueDashboardBinding(),
    ),
 GetPage(
      name: _Paths.BENIFICIARY_TAB,
      page: () => BenificiaryTabBar(),
      binding: BenificiaryBinding(),
    ),

    GetPage(
      name: _Paths.SIGNUP_SERVICE_FEE,
      page: () => const SignupServiceFeeView(),
      binding: SignupServiceFeeBinding(),
    ),
    GetPage(
      name: _Paths.SIGNUP_SERVICE_FEE_CONFIRM,
      page: () => const SignupServiceFeeConfirmView(),
      binding: SignupServiceFeeConfirmBinding(),
    ),

    GetPage(
      name: _Paths.BILLPAY_REPORT,
      page: () => const BillpayReportView(),
      binding: BillpayReportBinding(),
    ),
    GetPage(
      name: _Paths.BILL_DETAILS,
      page: () => const BillDetailsView(),
      binding: BillDetailsBinding(),
    ),

    GetPage(
      name: _Paths.Add_Balance_Dashboard_View,
      page: () => AddBalanceDashBoardView(),
      binding: AddBalanceBinding(),
    ),
    GetPage(
      name: _Paths.Add_Balance_Form_View,
      page: () => AddBalanceFormView(),
      binding: AddBalanceBinding(),
    ),

    GetPage(
      name: _Paths.TRANSACTION_CHARGE,
      page: () => TransactionChargeView(),
      binding: TransactionChargeBinding(),
    ),
    GetPage(
      name: _Paths.OFFER,
      page: () => const OfferView(),
      binding: OfferBinding(),
    ),
    GetPage(
      name: _Paths.QR,
      page: () =>  QRView(),
      binding: QRBinding(),
    ),
    GetPage(
      name: _Paths.PAYMENT_COLLECTION_HISTORY,
      page: () => PaymentCollectionHistoryView(),
      binding: PaymentCollectionHistoryBinding(),
    ),
    GetPage(
      name: _Paths.PAYMENT_COLLECTION_TAB_BAR,
      page: () => PaymentCollectionTabBarView(),
      binding: PaymentCollectionBinding(),
    ),
    GetPage(
      name: _Paths.WITHDRAW_HISTORY,
      page: () => WithdrawHistoryView(),
      binding: WithdrawHistoryBinding(),
    ),
    GetPage(
      name: _Paths.Notification_View,
      page: () => NotificationListView(),
      binding: NotificationListBinding(),
    ),


    GetPage(
      name: _Paths.CUSTOMERS,
      page: () => const CustomersView(),
      binding: CustomersBinding(),
    ),
    GetPage(
      name: _Paths.VENDORS,
      page: () => const VendorsView(),
      binding: VendorsBinding(),
    ),

    GetPage(
      name: _Paths.CUSTOMER_ADD,
      page: () => const CustomerAddView(),
      binding: CustomerAddBinding(),
    ),
    GetPage(
      name: _Paths.VENDOR_ADD,
      page: () => const VendorAddView(),
      binding: VendorAddBinding(),
    ),
    GetPage(
      name: _Paths.FAST_SALES_DETAILS,
      page: () => const FastSalesDetailsView(),
      binding: FastSalesDetailsBinding(),
    ),
    GetPage(
      name: _Paths.PREVIOUS_DUE,
      page: () => const PreviousDueView(),
      binding: PreviousDueBinding(),
    ),
    GetPage(
      name: _Paths.EXPENSES_REPORT,
      page: () => ExpensesReportView(),
      binding: ExpensesReportBinding(),
    ),
    GetPage(
      name: _Paths.EXPENSES_DETAILS_BY_HEAD,
      page: () => ExpensesDetailsByHeadView(),
      binding: ExpensesDetailsByHeadBinding(),
    ),
    GetPage(
      name: _Paths.ADD_NEW_EXPENSES,
      page: () => AddNewExpensesView(),
      binding: AddNewExpensesBinding(),
    ),
    GetPage(
      name: _Paths.DUE_REPORT,
      page: () => const DueReportView(),
      binding: DueReportBinding(),
    ),
    GetPage(
      name: _Paths.PRODUCT_LIST_FOR_BUY,
      page: () => ProductListForBuyView(),
      binding: ProductListForBuyBinding(),
    ),
    GetPage(
      name: _Paths.PRODUCT_DETAILS,
      page: () => ProductDetailsView(),
      binding: ProductDetailsBinding(),
    ),
    GetPage(
      name: _Paths.ADD_PRODUCT,
      page: () => AddProductView(),
      binding: AddProductBinding(),
    ),
    GetPage(
      name: _Paths.SALE_NOW,
      page: () => const SaleNowView(),
      binding: SaleNowBinding(),
    ),
    GetPage(
      name: _Paths.BUY_PRODUCT,
      page: () => const BuyProductView(),
      binding: BuyProductBinding(),
    ),
    GetPage(
      name: _Paths.SMS_VIEW,
      page: () => SMSView(),
      binding: SMSBinding(),
    ),

    // buy sell +++++++++++++++++++++++++++++++++++++++++++++ END ++++++++++++++++++++
  ];
}
