import 'dart:convert';

import 'package:get/get.dart';
import 'package:paystation/app/api_providers/api_manager.dart';
import 'package:paystation/app/api_providers/api_url.dart';
import 'package:paystation/app/models/buysell/add_product_model.dart';
import 'package:paystation/app/models/buysell/buy_model.dart';
import 'package:paystation/app/models/buysell/categoriesmodel.dart';
import 'package:paystation/app/models/buysell/customerlistmodel.dart';
import 'package:paystation/app/models/notification/popup_image_notification.dart';
import 'package:paystation/app/models/package%20model/package_list_model.dart';
import 'package:paystation/app/models/buysell/product_model.dart';
import 'package:paystation/app/models/buysell/sell_model.dart';
import 'package:paystation/app/models/shop_info_model.dart';
import 'package:paystation/app/models/buysell/vendorlistmodel.dart';
import 'package:paystation/app/modules/Due/Controller/due_dashboard_controller.dart';
import 'package:paystation/app/services/auth_service.dart';
import 'package:paystation/app/models/package model/my_current_package_model.dart';

class BuySellRepository {
  Future addCustomer(String name, String phone, String address) async {
    APIManager _manager = APIManager();
    final response =
        await _manager.postAPICallWithEncoded(ApiClient.addCustomer, {
      "name": name,
      "mobile": phone,
      "address": address
    }, {
      'token': '${Get.find<AuthService>().currentUser.value.token}',
      'Content-Type': 'application/json'
    });

    print('customer list: ${response}');
    return response;
  }

  Future addCustomerForDue(Map<String, String> data) async {
    APIManager _manager = APIManager();

    // Build query params string from Map
    final queryParams = Uri(queryParameters: data).query;

    final fullUrl = '${ApiClient.addCustomerForDue}?$queryParams';

    final response = await _manager.postAPICallWithEncoded(
      fullUrl,
      {}, // Empty body
      {
        'token': '${Get.find<AuthService>().currentUser.value.token}',
        'Content-Type': 'application/json',
      },
    );

    print('customer list: $response');
    return response;
  }

  Future<dynamic> sendSMSDue(List<AddDueId> dueIdList) async {
    APIManager _manager = APIManager();

    // Base URL without query parameters
    final String baseUrl = ApiClient
        .generateDuePaymentSmsLink; // Assuming this constant holds the base URL
    // e.g., ApiClient.generatePaymentLinkSmsDue = '/api/appapi/due/generate-payment-link-sms-due';

    // Build the query parameters string
    // This is the crucial part for handling arrays in query parameters
    List<String> querySegments = [];
    for (var item in dueIdList) {
      querySegments.add('due_id_list[]=${item.dueId}');
    }
    final String queryString = querySegments.join('&');

    final fullUrl =
        '$baseUrl?is_sms_need=1&$queryString'; // Construct the full URL with query parameters

    print('Sending SMS Due to URL: $fullUrl'); // For debugging

    final response = await _manager.get(
      fullUrl,
    );

    print('sendSMSDue response: $response');
    return response;
  }

  Future addDueAmountForCustomer(Map<String, String> data) async {
    APIManager _manager = APIManager();

    // Build query params string from Map
    final queryParams = Uri(queryParameters: data).query;

    final fullUrl = '${ApiClient.addDueAmountForCustomer}?$queryParams';

    final response = await _manager.get(
      fullUrl,
    );

    print('customer list: $response');
    return response;
  }

  Future getCustomerForDue(Map<String, String> data) async {
    APIManager _manager = APIManager();

    // Build query params string from Map
    final queryParams = Uri(queryParameters: data).query;

    final fullUrl = '${ApiClient.getCustomerForDue}?$queryParams';

    final response = await _manager.get(
      fullUrl,
    );

    print('customer list: $response');
    return response;
  }

  Future updateDue(id, Map<String, String> data) async {
    APIManager _manager = APIManager();

    // Build query params string from Map
    final queryParams = Uri(queryParameters: data).query;

    final fullUrl = '${ApiClient.dueUpdate}/$id?$queryParams';

    final response = await _manager.postAPICall(fullUrl, {});

    print('update list: $response');
    return response;
  }

  Future getSmsHistory(Map<String, String> data) async {
    APIManager _manager = APIManager();

    final fullUrl = ApiClient.smsHistoryDue;

    final response = await _manager.get(
      fullUrl,
    );

    print('smsHistoryDue list: $response');
    return response;
  }

  Future dueSummary(Map<String, String> data) async {
    APIManager _manager = APIManager();

    // Build query params string from Map
    final queryParams = Uri(queryParameters: data).query;

    final fullUrl = '${ApiClient.dueSummary}?$queryParams';

    final response = await _manager.get(
      fullUrl,
    );

    print('customer list: $response');
    return response;
  }

  Future duePaymentHistory(String customerID, String merchantID) async {
    APIManager _manager = APIManager();

    final fullUrl = '${ApiClient.duePaymentHistory}/$customerID/$merchantID';

    final response = await _manager.get(
      fullUrl,
    );

    print('duePaymentHistory list: $response');
    return response;
  }

  Future getDueByDate(Map<String, String> data) async {
    APIManager _manager = APIManager();

    // Build query params string from Map
    final queryParams = Uri(queryParameters: data).query;

    final fullUrl = '${ApiClient.dueByDate}?$queryParams';

    final response = await _manager.get(
      fullUrl,
    );

    print('customer list: $response');
    return response;
  }

  Future makeDuePaymentShare(Map<String, String> data) async {
    APIManager _manager = APIManager();

    // Build query params string from Map
    final queryParams = Uri(queryParameters: data).query;

    final fullUrl = '${ApiClient.makeDuePaymentShare}?$queryParams';

    final response = await _manager.get(
      fullUrl,
    );

    print('makeDuePaymentShare : $response');
    return response;
  }

  Future singleCustomerDue(id) async {
    APIManager _manager = APIManager();

    // Build query params string from Map

    final fullUrl = '${ApiClient.dueByCustomer}$id';

    final response = await _manager.get(
      fullUrl,
    );

    print('customer list: $response');
    return response;
  }

  Future<CustomerListModel> getCustomer() async {
    APIManager _manager = APIManager();
    final response = await _manager.getWithHeader(ApiClient.customerlist,
        {'token': '${Get.find<AuthService>().currentUser.value.token}'});

    print('customer list: ${response}');
    return CustomerListModel.fromJson(response);
  }

  Future<VendorListModel> getVendor() async {
    APIManager _manager = APIManager();
    final response = await _manager.getWithHeader(ApiClient.vendorlist,
        {'token': '${Get.find<AuthService>().currentUser.value.token}'});

    print('customer list: ${response}');
    return VendorListModel.fromJson(response);
  }

  Future addVendor(String name, String phone, String address) async {
    APIManager _manager = APIManager();
    final response =
        await _manager.postAPICallWithEncoded(ApiClient.addVendor, {
      "name": name,
      "mobile": phone,
      "address": address
    }, {
      'token': '${Get.find<AuthService>().currentUser.value.token}',
      'Content-Type': 'application/json'
    });

    print('customer list: ${response}');
    return response;
  }

  Future<PackageListModel> getPackages() async {
    APIManager _manager = APIManager();
    final response = await _manager.postAPICallWithHeader(ApiClient.packageList,
        {}, {'token': '${Get.find<AuthService>().currentUser.value.token}'});

    print('package list: ${response}');
    return PackageListModel.fromJson(response);
  }

  Future<CurrentPackageModel> currentPackage() async {
    APIManager _manager = APIManager();
    final response = await _manager.postAPICallWithHeader(
        ApiClient.currentPackage,
        {},
        {'token': '${Get.find<AuthService>().currentUser.value.token}'});

    print('package list: ${response}');
    return CurrentPackageModel.fromJson(response);
  }

  Future<PopUpImageNotificarionModel> getPopUpImageNotification() async {
    APIManager _manager = APIManager();
    final response = await _manager.get(
      "${ApiClient.getPopUpImageNotification}${Get.find<AuthService>().currentUser.value.customerCode.toString()}/Agent",
    );

    print('notification image popup list: ${response}');
    return PopUpImageNotificarionModel.fromJson(response);
  }

  Future buyPackage(id, pin, packageId, gateway) async {
    APIManager _manager = APIManager();
    final response =
        await _manager.postAPICallWithHeader(ApiClient.buyPackage, {
      "package_id": id.toString(),
      "pin": pin,
      "package_purchase": packageId,
      "gateway": gateway,
    }, {
      'token': '${Get.find<AuthService>().currentUser.value.token}'
    });

    print('package list: ${response}');
    return response;
  }

  Future<ProductModel> getProducts() async {
    APIManager _manager = APIManager();
    final response = await _manager.postAPICallWithHeader(ApiClient.productList,
        {}, {'token': '${Get.find<AuthService>().currentUser.value.token}'});

    print('product list: ${response}');
    return ProductModel.fromJson(response);
  }

  Future<ProductModel> getProductByBarcode(String barcode) async {
    APIManager _manager = APIManager();
    final response = await _manager.postAPICallWithEncoded(
        ApiClient.productByBarcode,
        {"barcode": barcode},
        {'token': '${Get.find<AuthService>().currentUser.value.token}'});

    print('barcode product: ${response}');
    return ProductModel.fromJson(response);
  }

  Future<CategoriesModel> getCategories() async {
    APIManager _manager = APIManager();
    final response = await _manager.getWithHeader(ApiClient.categories,
        {'token': '${Get.find<AuthService>().currentUser.value.token}'});

    print('cat list: ${response}');
    return CategoriesModel.fromJson(response);
  }

  Future<SubCategoriesModel> getSubCategories(String id) async {
    APIManager _manager = APIManager();
    final response = await _manager.getWithHeader(ApiClient.subCategories + id,
        {'token': '${Get.find<AuthService>().currentUser.value.token}'});

    print('sub cat list: ${response}');
    return SubCategoriesModel.fromJson(response);
  }

  Future getDonationProjectList() async {
    APIManager _manager = APIManager();
    final response = await _manager.get(ApiClient.subCategories);

    print('donation project list: ${response}');
    return response;
  }

  Future addProduct(AddProductModel product, List image) async {
    APIManager _manager = APIManager();
    final response = await _manager.multipartPostAPI(
        ApiClient.addProduct, product.toJson().cast(), image, {
      'token': '${Get.find<AuthService>().currentUser.value.token}',
    });

    print('shop list: $response');
    return response;
  }

  Future salePlaceOrder(SellModel sellModel) async {
    APIManager _manager = APIManager();
    final response = await _manager
        .postAPICallWithHeader(ApiClient.salePlaceOrder, sellModel.toJson(), {
      'token': '${Get.find<AuthService>().currentUser.value.token}',
      'Content-Type': 'application/json'
    });

    print('sale order: ${response}');
    return response;
  }

  Future buyPlaceOrder(BuyModel sellModel) async {
    APIManager _manager = APIManager();
    final response = await _manager
        .postAPICallWithHeader(ApiClient.buyPlaceOrder, sellModel.toJson(), {
      'token': '${Get.find<AuthService>().currentUser.value.token}',
      'Content-Type': 'application/json'
    });

    print('sale order: ${response}');
    return response;
  }

  Future getBuySellReport() async {
    APIManager _manager = APIManager();
    final response = await _manager.getWithHeader(ApiClient.buysellReport,
        {'token': '${Get.find<AuthService>().currentUser.value.token}'});

    print('buysell list: ${response}');
    return response;
  }

  // test

  Future getAllCompany() async {
    APIManager _manager = APIManager();
    final response = await _manager.get(
      "http://192.168.10.209:8000/api/v1/companies/",
    );

    print('company list: ${response}');
    return response;
  }
}
