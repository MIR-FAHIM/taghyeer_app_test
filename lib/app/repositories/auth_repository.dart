import 'dart:convert';

import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;
import 'package:taghyeer/app/api_providers/api_manager.dart';
import 'package:taghyeer/app/api_providers/api_url.dart';



class AuthRepository  {
  final userdata = GetStorage();




  ///User login api call
  @override
  userLogin(String userName, String pass,) async {
    Map _loginData = {
      'username': userName,
      'password': '$pass',
      'expiresInMins': '30',

    };

    APIManager _manager = APIManager();
    final response =
    await _manager.postAPICall(ApiClient.login, _loginData);

    print('user login: ${response}');

    return response;
  }


}
