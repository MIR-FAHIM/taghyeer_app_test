import 'package:taghyeer/app/api_providers/api_manager.dart';
import 'package:taghyeer/app/api_providers/api_url.dart';

class ProductRepository {
  final APIManager _apiManager = APIManager();

  Future<dynamic> getAllProducts({
    required int limit,
    required int skip,
  }) async {
    try {
      final response = await _apiManager.get(
        "${ApiClient.products}?limit=$limit&skip=$skip",
      );

      return response;
    } catch (e) {
      print("ProductRepository error: $e");
      return null;
    }
  }
}