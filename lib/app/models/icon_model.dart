import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:paystation/app/Page/Transaction_successful.dart';
import 'package:paystation/app/Page/installment_page.dart';
import 'package:paystation/app/Page/sale_page.dart';
import 'package:paystation/app/modules/Sales/Buy/buy_item_list.dart';
import 'package:paystation/app/modules/Sales/expense/expense_dashboard.dart';
import 'package:paystation/app/modules/contacts_list/contact_list_view.dart';
import 'package:paystation/app/modules/eTicket/views/bus_ticket/views/bus_ticket_web_view.dart';
import 'package:paystation/app/modules/home/controllers/home_controller.dart';
import 'package:paystation/app/routes/app_pages.dart';
import 'package:paystation/common/ui.dart';

class IconModel {
  String? title;
  String? image;
  VoidCallback? press;

  IconModel({this.title, this.image, this.press});
}

List<IconModel> iconButtonData = [
  IconModel(
      title: 'Payment Collection',
      image: "assets/images/hand.png",
      press: () {

        if(Get.find<HomeController>().getFeaturePermissionOnCustomerModel.value.data!.allowCollection == 0) {
          Get.showSnackbar(Ui.ErrorSnackBar(
              message: "You are not permitted for this feature now.", title: 'Error'.tr));
        }else{
          Get.toNamed(Routes.PAYMENT_COLLECTION);
        }

      }),
  IconModel(
      title: 'Mobile Recharge',
      image: "assets/device.png",
      press: () {
        // Get.offNamed(Routes.RECHARGE);
        Get.toNamed(Routes.RECHARGE);
      }),
  IconModel(
      title: 'Bill Payment',
      image: "assets/bill.png",
      press: () {
        Get.toNamed(Routes.BILL_PAYMENT);
      }),
  IconModel(
      title: 'E-ticketing',
      image: "assets/images/booking.png",
      press: () {
        Get.toNamed(Routes.E_TICKET);
      }),

  IconModel(
      title: 'Withdraw',
      image: "assets/drawer/4.png",
      press: () {

        if(Get.find<HomeController>().getFeaturePermissionOnCustomerModel.value.data!.allowSales == 0) {
          Get.showSnackbar(Ui.ErrorSnackBar(
              message: "Upcoming....", title: 'Error'.tr));
        }else{
          Get.toNamed(Routes.WITHDRAW);
        }

      }),
  IconModel(
      title: 'Due',
      image: "assets/sales/pending.png",

      press: () {

       if(Get.find<HomeController>().getFeaturePermissionOnCustomerModel.value.data!.allowSales == 0) {
         Get.showSnackbar(Ui.ErrorSnackBar(
             message: "Upcoming....", title: 'Error'.tr));
       }else{
         Get.toNamed(Routes.Due_DashBoard);
       }

       // Get.toNamed(Routes.SALES);
      // Get.toNamed(Routes.Due_DashBoard);
        // Get.to(SalePage());
      }),
  IconModel(
      title: 'EMI',
      image: "assets/emi.png",
      press: () {
        // if(Get.find<HomeController>().getFeaturePermissionOnCustomerModel.value.data!.allowEmi == 0) {
        //   Get.showSnackbar(Ui.ErrorSnackBar(
        //       message: "You are not allowed yet....", title: 'Error'.tr));
        // }else{
        //   Get.toNamed(Routes.CREATEEMI);
        // }

        if(Get.find<HomeController>().getFeaturePermissionOnCustomerModel.value.data!.allowEmi == 0) {
          Get.showSnackbar(Ui.ErrorSnackBar(
              message: "You are not allowed for EMI.", title: 'Error'.tr));
        }else{
          Get.toNamed(Routes.CREATEEMI);
        }


        // Get.to(SalePage());
      }),
  IconModel(
      title: 'My shop',
      image: "assets/images/shop.png",
      press: () {
        Get.showSnackbar(Ui.ErrorSnackBar(
            message: "Upcoming....", title: 'Error'.tr));
        // Get.toNamed(Routes.Due_DashBoard);
      }),

  IconModel(
      title: 'Distributor',
      image: "assets/sell.png",
      press: () {
        if(Get.find<HomeController>().getFeaturePermissionOnCustomerModel.value.data!.allowSales == 0) {
          Get.showSnackbar(Ui.ErrorSnackBar(
              message: "Upcoming....", title: 'Error'.tr));
        }else{
          Get.toNamed(Routes.NAVANADUE);
        }

      }),
];

List<IconModel> billPayment = [
  IconModel(
      title: 'Electricity',
      image: "assets/bill/elect.png",
      press: () {
        Get.toNamed(Routes.ELECTRICITY_BILL);
      }),
  IconModel(
      title: 'Gas',
      image: "assets/bill/GAS.png",
      press: () {
        Get.toNamed(Routes.WATER_BILL);
      }),
  IconModel(
      title: 'Water',
      image: "assets/bill/Water-Bill.png",
      press: () {
        Get.toNamed(Routes.GAS_BILL);
      }),
  IconModel(
      title: 'Telephone',
      image: "assets/bill/Telephone.png",
      press: () {
        Get.toNamed(Routes.TELEPHONE_BILL);
      }),
  IconModel(
      title: 'TV',
      image: "assets/bill/TV.png",
      press: () {
        Get.toNamed(Routes.DTH_BILL);
      }),
  IconModel(
      title: 'Internet',
      image: "assets/bill/int.png",
      press: () {
        Get.toNamed(Routes.INTERNET_BILL);
      }),
];

List<IconModel> saless = [
  IconModel(
      title: 'Sell',
      image: "assets/sales/sell.png",
      press: () {
        Get.to(SalePage());
        // Get.toNamed(Routes.DTH_BILL);
      }),
  IconModel(
      title: 'Buy',
      image: "assets/sales/buy.png",
      press: () {
        Get.to(BuyListItem());
      }),
  IconModel(
      title: 'Due',
      image: "assets/sales/due.png",
      press: () {
        Get.toNamed(Routes.Due_DashBoard);
      }),
  IconModel(
      title: 'Consumption',
      image: "assets/sales/cost.png",
      press: () {
        Get.to(ExpenseDashBoard());
      }),
  IconModel(
      title: 'Customer',
      image: "assets/sales/user.png",
      press: () {
        Get.toNamed(Routes.CUSTOMERS);
      }),
  IconModel(
      title: 'Vendors',
      image: "assets/sales/vendor.png",
      press: () {
        Get.toNamed(Routes.VENDORS);
      }),
  IconModel(
      title: 'Product',
      image: "assets/sales/product.png",
      press: () {
        Get.toNamed(Routes.PRODUCT_LIST_FOR_BUY);
        //Get.to(BuyListItem());
      }),

  IconModel(
      title: 'SMS',
      image: "assets/sales/sms.png",
      press: () {
        Get.toNamed(Routes.SMS_VIEW);
        //Get.to(BuyListItem());
      }),
];

List<IconModel> banks = [
  IconModel(title: 'City Bank', image: "assets/city.jpeg", press: () {}),
  IconModel(title: 'DBBL', image: "assets/dbbl.jpeg", press: () {}),
  IconModel(title: 'EBL', image: "assets/ebl.jpeg", press: () {}),
  IconModel(title: 'UCB', image: "assets/ucb.jpeg", press: () {}),
];

List<IconModel> mobileBank = [
  IconModel(title: 'Bkash', image: "assets/bk.jpeg", press: () {}),
  IconModel(title: 'Nagad', image: "assets/ng.jpeg", press: () {}),
  IconModel(title: 'Rocket', image: "assets/rocket.jpeg", press: () {}),
  IconModel(title: 'Upay', image: "assets/upay.jpeg", press: () {}),

];

List<IconModel> linkShare = [
  IconModel(title: 'Bkash', image: "assets/link/phone.png", press: () {}),
  IconModel(title: 'Nagad', image: "assets/link/fb.png", press: () {}),
  IconModel(title: 'Rocket', image: "assets/link/wh.png", press: () {}),
  IconModel(title: 'Upay', image: "assets/link/imo.png", press: () {}),
];

List<IconModel> simOperators = [
  IconModel(title: '017', image: "assets/sim/gp.png", press: () {}),
  IconModel(title: '013', image: "assets/sim/gp.png", press: () {}),
  IconModel(title: '018', image: "assets/sim/robi.png", press: () {}),
  IconModel(title: '014', image: "assets/sim/bl.png", press: () {}),
  IconModel(title: '019', image: "assets/sim/bl.png", press: () {}),
  IconModel(title: '016', image: "assets/sim/art.png", press: () {}),
  IconModel(title: '015', image: "assets/sim/teletalk.png", press: () {}),
];

List<IconModel> eticket = [
  IconModel(title: 'Biman', image: "assets/eticket/plane.png", press: () {}),
  IconModel(title: 'Bus', image: "assets/eticket/bus.png", press: () {
    Get.to(()=>  BusTicketWeb(),);
  }),
  IconModel(title: 'Launch', image: "assets/eticket/ship.png", press: () {}),
  IconModel(title: 'Movie', image: "assets/eticket/movie.png", press: () {}),
 // IconModel(title: 'Train', image: "assets/eticket/train.png", press: () {}),
];

List<IconModel> waterBill = [
  IconModel(title: 'Khulna WASA', image: "assets/bill/dwasa.png", press: () {}),
  IconModel(title: 'Dhaka WASA', image: "assets/bill/kwasa.png", press: () {}),
  IconModel(
      title: 'Rajshahi WASA', image: "assets/bill/rwasa.jpg", press: () {}),
];

List<IconModel> gasBill = [
  IconModel(
      title: 'Jalalabad', image: "assets/bill/jalalabad.png", press: () {}),
  IconModel(
      title: 'Bakhrabad Gas', image: "assets/bill/bakhrabad.png", press: () {}),
  IconModel(
      title: 'Pashchimanchal Gas', image: "assets/bill/pgcl.png", press: () {}),
];

List<IconModel> tvBill = [
  IconModel(
      title: 'Akash DTH', image: "assets/bill/Akash-Logo.png", press: () {}),
  IconModel(
      title: 'Sylhet Cable Vision', image: "assets/bill/scs.jpg", press: () {}),
  IconModel(
      title: 'Bengal Digital',
      image: "assets/bill/bengal_digital.jpg",
      press: () {}),
  IconModel(
      title: 'Bumbell Bee', image: "assets/bill/bumbell.png", press: () {}),
  IconModel(
      title: 'Nation Electronics & Cable Networks',
      image: "assets/bill/nation.jpeg",
      press: () {}),
];

List<IconModel> internetBill = [
  IconModel(
      title: 'BTCL Bangladesh', image: "assets/bill/btcl.png", press: () {}),
  IconModel(
      title: 'Carnival', image: "assets/bill/carnival.jpeg", press: () {}),
  IconModel(
      title: 'ICC Communication', image: "assets/bill/icc.jpeg", press: () {}),
  IconModel(
      title: 'Sam Online', image: "assets/bill/sam_online.jpeg", press: () {}),
  IconModel(title: 'Amber IT', image: "assets/bill/amber.jpeg", press: () {}),
];

List<IconModel> telephoneBill = [
  IconModel(title: 'BTCL', image: "assets/bill/btcl.png", press: () {}),
  IconModel(
      title: 'AmberIT IP Phone',
      image: "assets/bill/amber_phone.jpeg",
      press: () {}),
  IconModel(
      title: 'BTCL Alaap', image: "assets/bill/BTCL_Alaap.png", press: () {}),
  IconModel(
      title: 'Brilliant Connect',
      image: "assets/bill/brilliant_connect.jpg",
      press: () {}),
];

List<IconModel> paymentMethod = [
  IconModel(
      title: 'Hand Cash',
      image: "assets/images/hand.png",
      press: () {
        Get.to(TransactionSuccessful());
      }),
  IconModel(
      title: 'EMI',
      image: "assets/recharge/cash.png",
      press: () {
        InstallmentPage();
      }),
  IconModel(
      title: 'Digital Payment', image: "assets/sales/cost.png", press: () {}),
  IconModel(
      title: 'Due Book',
      image: "assets/images/list.png",
      press: () {
        Get.to(ContactListView());
      }),
];
