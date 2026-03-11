import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:taghyeer/app/models/products/product_model.dart';
import 'package:taghyeer/app/repositories/product_repository.dart';

class ProductController extends GetxController {
  final ProductRepository _repository = ProductRepository();

  int skip = 0;
  final int limit = 10;

  final products = <ProductModel>[].obs;
  final isLoading = false.obs;
  final isPaginationLoading = false.obs;
  final errorMessage = ''.obs;
  final hasMore = true.obs;

  final scrollController = ScrollController();

  @override
  void onInit() {
    super.onInit();
    fetchProducts();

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
      loadMoreProducts();
    }
  }

  Future<void> fetchProducts() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';
      skip = 0;
      hasMore.value = true;

      final resp = await _repository.getAllProducts(
        skip: skip,
        limit: limit,
      );

      if (resp == null) {
        errorMessage.value = 'Failed to load products';
        products.clear();
        return;
      }

      final productResponse = ProductResponseModel.fromJson(resp);

      products.value = productResponse.products ?? [];

      final fetchedProducts = productResponse.products ?? [];
      if (fetchedProducts.length < limit) {
        hasMore.value = false;
      } else {
        skip += limit;
      }
    } catch (e) {
      errorMessage.value = 'Something went wrong';
      products.clear();
      debugPrint('fetchProducts error: $e');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> loadMoreProducts() async {
    if (isPaginationLoading.value || isLoading.value || !hasMore.value) return;

    try {
      isPaginationLoading.value = true;

      final resp = await _repository.getAllProducts(
        skip: skip,
        limit: limit,
      );

      if (resp == null) {
        return;
      }

      final productResponse = ProductResponseModel.fromJson(resp);
      final newProducts = productResponse.products ?? [];

      if (newProducts.isEmpty) {
        hasMore.value = false;
      } else {
        products.addAll(newProducts);
        skip += limit;

        if (newProducts.length < limit) {
          hasMore.value = false;
        }
      }
    } catch (e) {
      debugPrint('loadMoreProducts error: $e');
    } finally {
      isPaginationLoading.value = false;
    }
  }

  Future<void> refreshProducts() async {
    await fetchProducts();
  }
}