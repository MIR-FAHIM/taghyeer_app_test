import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taghyeer/app/models/post/post_model.dart';

import 'package:taghyeer/app/repositories/posts_repository.dart';

class PostsController extends GetxController {

  final PostRepository _repository = PostRepository();

  int skip = 0;
  final int limit = 10;

  final posts = <PostModel>[].obs;

  final isLoading = false.obs;
  final isPaginationLoading = false.obs;
  final errorMessage = ''.obs;
  final hasMore = true.obs;

  final scrollController = ScrollController();

  @override
  void onInit() {
    super.onInit();

    fetchPosts();

    scrollController.addListener(_onScroll);
  }

  @override
  void onClose() {
    scrollController.dispose();
    super.onClose();
  }

  void _onScroll() {
    if (scrollController.position.pixels >=
        scrollController.position.maxScrollExtent - 200) {
      loadMorePosts();
    }
  }

  Future<void> fetchPosts() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';
      skip = 0;
      hasMore.value = true;

      final resp = await _repository.getAllPost(
        skip: skip,
        limit: limit,
      );

      if (resp == null) {
        errorMessage.value = 'Failed to load posts';
        posts.clear();
        return;
      }

      final response = PostResponseModel.fromJson(resp);

      posts.value = response.posts ?? [];

      final fetchedPosts = response.posts ?? [];

      if (fetchedPosts.length < limit) {
        hasMore.value = false;
      } else {
        skip += limit;
      }

    } catch (e) {

      errorMessage.value = 'Something went wrong';
      posts.clear();

      debugPrint('fetchPosts error: $e');

    } finally {
      isLoading.value = false;
    }
  }

  Future<void> loadMorePosts() async {

    if (isPaginationLoading.value || isLoading.value || !hasMore.value) return;

    try {

      isPaginationLoading.value = true;

      final resp = await _repository.getAllPost(
        skip: skip,
        limit: limit,
      );

      if (resp == null) return;

      final response = PostResponseModel.fromJson(resp);
      final newPosts = response.posts ?? [];

      if (newPosts.isEmpty) {

        hasMore.value = false;

      } else {

        posts.addAll(newPosts);
        skip += limit;

        if (newPosts.length < limit) {
          hasMore.value = false;
        }

      }

    } catch (e) {

      debugPrint('loadMorePosts error: $e');

    } finally {

      isPaginationLoading.value = false;

    }
  }

  Future<void> refreshPosts() async {
    await fetchPosts();
  }
}