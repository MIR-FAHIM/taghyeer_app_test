import 'package:http/http.dart' as http;

abstract class APIManagerInterface {
  Future<dynamic> postAPICallWithHeader(
      String url, Map param, Map<String, String> headerData);
  Future<dynamic> postAPICallWithEncoded(
      String url, Map param, Map<String, String> headerData);

  Future<dynamic> postAPICall(String url, Map param);

  Future<dynamic> multipartPostAPI(String url, Map<String, String> param,
      var images, Map<String, String> headerData);

  Future<dynamic> get(String url);

  Future<dynamic> getWithHeader(String url, Map<String, String> headerData);

  apiresponse(http.Response response);
}
