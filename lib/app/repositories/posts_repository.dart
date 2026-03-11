import 'package:taghyeer/app/api_providers/api_manager.dart';
import 'package:taghyeer/app/api_providers/api_url.dart';

class PostRepository {
  final APIManager _apiManager = APIManager();

  Future<dynamic> getAllPost({
    required int limit,
    required int skip,
  }) async {
    try {
      final response = await _apiManager.get(
        "${ApiClient.posts}?limit=$limit&skip=$skip",
      );

      return response;
    } catch (e) {
      print("getAllPost error: $e");
      return null;
    }
  }
}