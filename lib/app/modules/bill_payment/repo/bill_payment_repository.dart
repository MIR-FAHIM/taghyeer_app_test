import 'dart:convert';

import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:paystation/app/api_providers/api_manager.dart';
import 'package:paystation/app/api_providers/api_manager_ineterface.dart';
import 'package:paystation/app/api_providers/api_url.dart';
import 'package:paystation/app/models/favourite_bill_list_model.dart';
import 'package:paystation/app/modules/bill_payment/repo/interface.dart';

import '../../../services/auth_service.dart';

class BillPaymentRepository extends BillPaymentRepositoryInterface {
  final APIManagerInterface _apiManagerInterface = APIManager();

  @override
  Future<FavouriteListModel> getFavBillList() async {
    // String token = Get.find<AuthService>().currentUser.value.token!;

    var headers = {'token': 'loqCAASkg4v9RnKAuQxZkZElJ5eTBYYZZyb19Awn'};

    final response = await _apiManagerInterface.postAPICallWithHeader(ApiClient.favouriteBiller, {}, headers);

    print('Favourite Biller: ${response}');
    return FavouriteListModel.fromJson(response);
  }

  @override
  Future<dynamic> deleteFavBiller() async {
    // String token = Get.find<AuthService>().currentUser.value.token!;

    var headers = {'token': 'IMBkVG1UFCE8VABPg5TI14yY44StEfWqF341OAlh'};

    final response = await _apiManagerInterface.postAPICallWithHeader(ApiClient.deleteFavouriteBiller, {}, headers);

    print('Delete Biller: ${response}');
    return response;
  }

  @override
  Future<dynamic> deleteFavBillerTemp(String id) async {
    String token = Get.find<AuthService>().currentUser.value.token!;

    var headers = {'token': token};

    // var headers = {'token': 'IMBkVG1UFCE8VABPg5TI14yY44StEfWqF341OAlh'};
    Map data = {'saved_bill_id': id};

    var url = 'https://shl.com.bd/api/appapi/billpay/remove-favourite-biller';

    var response = await http.post(Uri.parse(url), headers: headers, body: data);
    var resp = json.decode(response.body);

    print('Delete Biller: ${resp}');
    return resp;
  }

  @override
  Future<FavouriteListModel> getFavBill() async {
    String token = Get.find<AuthService>().currentUser.value.token!;

    // var headers = {'token': 'IMBkVG1UFCE8VABPg5TI14yY44StEfWqF341OAlh'};

    var headers = {'token': token};

    var url = 'https://shl.com.bd/api/appapi/billpay/get-favourite-biller';

    var response = await http.post(Uri.parse(url), headers: headers);
    var resp = json.decode(response.body);

    print('Bill Charge : $resp');

    return FavouriteListModel.fromJson(resp);
  }
}
