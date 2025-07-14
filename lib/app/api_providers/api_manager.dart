import 'dart:convert';
import 'dart:io';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:paystation/app/api_providers/api_manager_ineterface.dart';
import 'package:paystation/app/api_providers/customExceptions.dart';
import 'package:paystation/app/routes/app_pages.dart';
import 'package:paystation/app/services/auth_service.dart';

class APIManager extends APIManagerInterface {
  @override
  Future<dynamic> postAPICallWithHeader(
      String url, var param, Map<String, String> headerData) async {
    print("Calling API: $url");
    print("Calling parameters: $param");

    print("Calling header: $headerData");

    var responseJson;
    try {
      final response =
      await http.post(Uri.parse(url), body: param, headers: headerData);
      responseJson = apiresponse(response);
      print("response from api manager $responseJson");

      if(responseJson['message'] == 'Invalid token.' ){
        String phone =
            Get.find<AuthService>().currentUser.value.mobileNumber ?? '';
        Get.find<AuthService>().removeCurrentUser();
        Get.find<AuthService>().setFirstLoggedOrNot(false);
        Get.find<AuthService>().deleteCacheDir();
        Get.find<AuthService>().deleteAppDir();
        Get.offAllNamed(Routes.SPLASHSCREEN, arguments: phone);
      }
    } on SocketException {
      throw FetchDataException('No Internet connection');
    } catch (e) {
      print("all error is $e");
    }
    return responseJson;
  }

  Future<dynamic> postAPICallWithEncoded(
      String url, Map param, Map<String, String> headerData) async {
    print("Calling API: $url");
    print("Calling parameters: $param");
    headerData["remark"] = "Merchant";
    print("Calling header: $headerData");

    var responseJson;
    try {
      final response = await http.post(Uri.parse(url),
          body: jsonEncode(param), headers: headerData);
      print(response);
      responseJson = apiresponse(response);
      print(responseJson);
      if(responseJson['message'] == 'Invalid token.' ){
        String phone =
            Get.find<AuthService>().currentUser.value.mobileNumber ?? '';
        Get.find<AuthService>().removeCurrentUser();
        Get.find<AuthService>().setFirstLoggedOrNot(false);
        Get.find<AuthService>().deleteCacheDir();
        Get.find<AuthService>().deleteAppDir();
        Get.offAllNamed(Routes.SPLASHSCREEN, arguments: phone);
      }
    } on SocketException {
      throw FetchDataException('No Internet connection');
    }
    return responseJson;
  }

  @override
  Future<dynamic> postAPICall(String url, Map param) async {
    print("Calling API: $url");
    print("Calling parameters: $param");
    Map<String, String> headerData = {};
    headerData["remark"] = "Merchant";
    print("Calling header: $headerData");
    var responseJson;
    try {
      final response =
          await http.post(Uri.parse(url), body: param, headers: headerData);
      print(response);
      responseJson = apiresponse(response);
      print(responseJson);
      if(responseJson['message'] == 'Invalid token.' ){
        String phone =
            Get.find<AuthService>().currentUser.value.mobileNumber ?? '';
        Get.find<AuthService>().removeCurrentUser();
        Get.find<AuthService>().setFirstLoggedOrNot(false);
        Get.find<AuthService>().deleteCacheDir();
        Get.find<AuthService>().deleteAppDir();
        Get.offAllNamed(Routes.SPLASHSCREEN, arguments: phone);
      }
    } on SocketException {
      throw FetchDataException('No Internet connection');
    }
    return responseJson;
  }
  @override
  Future<dynamic> postAPICallWithoutHeader(String url, Map param) async {
    print("Calling API: $url");
    print("Calling parameters: $param");



    var responseJson;
    try {
      final response =
          await http.post(Uri.parse(url), body: param,);
      print(response);
      responseJson = apiresponse(response);
      print(responseJson);
      if(responseJson['message'] == 'Invalid token.' ){
        String phone =
            Get.find<AuthService>().currentUser.value.mobileNumber ?? '';
        Get.find<AuthService>().removeCurrentUser();
        Get.find<AuthService>().setFirstLoggedOrNot(false);
        Get.find<AuthService>().deleteCacheDir();
        Get.find<AuthService>().deleteAppDir();
        Get.offAllNamed(Routes.SPLASHSCREEN, arguments: phone);
      }
    } on SocketException {
      throw FetchDataException('No Internet connection');
    }
    return responseJson;
  }

  @override
  Future<dynamic> multipartPostAPI(String url, Map<String, String> param,
      var images, Map<String, String> headerData) async {
    print("Calling API: $url");
    print("Calling parameters: $param");
    headerData["remark"] = "Merchant";
    print("Calling header: $headerData");
    var responseJson;
    try {
      var request = http.MultipartRequest('POST', Uri.parse(url));
      request.fields.addAll(param);

      print('fgdf');

      for (var item in images) {
        String fileName = item.path.split("/").last;
        var stream = http.ByteStream(item.openRead());

        stream.cast();

        print(stream);
        // get file length

        var length = await item.length(); //imageFile is your image file

        // multipart that takes file
        var multipartFileSign = await http.MultipartFile(
            'files[]', stream, length,
            filename: fileName);

        request.files.add(await multipartFileSign);
      }
      request.headers.addAll(headerData);
      print('fngdfkngdf');
      http.StreamedResponse streamedResponse = await request.send();

      var response = await http.Response.fromStream(streamedResponse);

      print(response.statusCode);
      responseJson = apiresponse(response);
      print(responseJson);
    } on SocketException {
      throw FetchDataException('No Internet connection');
    }
    return responseJson;
  }

  @override
  Future<dynamic> postAPICallHeader(
      String url, Map<String, String> headerData) async {
    print("Calling API: $url");
    headerData["remark"] = "Agent";
    print("Calling header: $headerData");
    var responseJson;
    try {
      final response = await http.post(Uri.parse(url), headers: headerData);
      print("$response");
      responseJson = apiresponse(response);
      print(responseJson);
      if(responseJson['message'] == 'Invalid token.' ){
        String phone =
            Get.find<AuthService>().currentUser.value.mobileNumber ?? '';
        Get.find<AuthService>().removeCurrentUser();
        Get.find<AuthService>().setFirstLoggedOrNot(false);
        Get.find<AuthService>().deleteCacheDir();
        Get.find<AuthService>().deleteAppDir();
        Get.offAllNamed(Routes.SPLASHSCREEN, arguments: phone);
      }
    } on SocketException {
      throw FetchDataException('No Internet connection');
    }
    return responseJson;
  }

  @override
  Future<dynamic> get(String url) async {
    print("Calling API: $url");
    Map<String, String> headerData = {};
    headerData["remark"] = "Merchant";
    print("Calling header: $headerData");
    var responseJson;
    try {
      final response = await http.get(Uri.parse(url), headers: headerData);
      print(response.body);
      responseJson = apiresponse(response);
    } on SocketException {
      throw FetchDataException('No Internet connection');
    }
    return responseJson;
  }
  @override
  Future<dynamic> getWithoutHeader(String url) async {
    print("Calling API: $url");
    Map<String, String> headerData = {};

    print("Calling header: $headerData");
    var responseJson;
    try {
      final response = await http.get(Uri.parse(url));
      print(response.body);
      responseJson = apiresponse(response);
      if(responseJson['message'] == 'Invalid token.' ){
        String phone =
            Get.find<AuthService>().currentUser.value.mobileNumber ?? '';
        Get.find<AuthService>().removeCurrentUser();
        Get.find<AuthService>().setFirstLoggedOrNot(false);
        Get.find<AuthService>().deleteCacheDir();
        Get.find<AuthService>().deleteAppDir();
        Get.offAllNamed(Routes.SPLASHSCREEN, arguments: phone);
      }
    } on SocketException {
      throw FetchDataException('No Internet connection');
    }
    return responseJson;
  }

  @override
  Future<dynamic> getWithHeader(
      String url, Map<String, String> headerData) async {
    print("Calling API: $url");
    headerData["remark"] = "Merchant";
    print('token: $headerData');
    var responseJson;
    try {
      final response = await http.get(Uri.parse(url), headers: headerData);
      print(response.body);
      responseJson = apiresponse(response);
      if(responseJson['message'] == 'Invalid token.' ){
        String phone =
            Get.find<AuthService>().currentUser.value.mobileNumber ?? '';
        Get.find<AuthService>().removeCurrentUser();
        Get.find<AuthService>().setFirstLoggedOrNot(false);
        Get.find<AuthService>().deleteCacheDir();
        Get.find<AuthService>().deleteAppDir();
        Get.offAllNamed(Routes.SPLASHSCREEN, arguments: phone);
      }
    } on SocketException {
      throw FetchDataException('No Internet connection');
    }
    return responseJson;
  }

  @override
  dynamic apiresponse(http.Response response) {
    switch (response.statusCode) {
      case 200:
        var responseJson = json.decode(response.body.toString());
        return responseJson;
      case 400:
        var responseJson = json.decode(response.body.toString());
        return responseJson;
      case 401:
      case 403:
        throw UnauthorisedException(response.body.toString());
      case 500:
      default:
        throw FetchDataException(
            'Error occurred while communicating with Server with StatusCode: ${response.statusCode}');
    }
  }
}
