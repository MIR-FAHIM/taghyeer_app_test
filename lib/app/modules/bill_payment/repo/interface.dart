import 'dart:convert';

import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:paystation/app/api_providers/api_manager.dart';
import 'package:paystation/app/api_providers/api_url.dart';
import 'package:paystation/app/models/favourite_bill_list_model.dart';

import '../../../services/auth_service.dart';

abstract class BillPaymentRepositoryInterface {
  Future<FavouriteListModel> getFavBillList();

  Future<dynamic> deleteFavBiller();

  Future<dynamic> deleteFavBillerTemp(String id);

  Future<FavouriteListModel> getFavBill();
}
