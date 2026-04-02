import 'dart:async';
import 'package:api_test_app/model/prodects/prodect_model.dart';
import 'package:api_test_app/service/api_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


class ProductController extends GetxController {
  final ApiService api = ApiService();

  var productList = <ProductModel>[].obs;
  var isLoading = false.obs;
  var isBottomLoading = false.obs;
  var hasError = false.obs;

  int limit = 10;
  int skip = 0;
  bool hasMore = true;

  String searchText = '';
  Timer? debounce;

  ScrollController scrollController = ScrollController();

  @override
  void onInit() {
    fetchProducts();
    scrollListener();
    super.onInit();
  }

  void scrollListener() {
    scrollController.addListener(() {
      if (scrollController.position.pixels ==
              scrollController.position.maxScrollExtent &&
          hasMore &&
          !isBottomLoading.value) {
        fetchMore();
      }
    });
  }

  void fetchProducts() async {
    try {
      isLoading(true);
      hasError(false);

      skip = 0;
      hasMore = true;

      final data = await api.fetchProducts(limit: limit, skip: skip);

      productList.assignAll(data);
    } catch (e) {
      hasError(true);
    } finally {
      isLoading(false);
    }
  }

  void fetchMore() async {
    try {
      isBottomLoading(true);

      skip += limit;

      final data = await api.fetchProducts(
        limit: limit,
        skip: skip,
        query: searchText,
      );

      if (data.isEmpty) {
        hasMore = false;
      } else {
        productList.addAll(data);
      }
    } finally {
      isBottomLoading(false);
    }
  }

  void SearchingDatas(String value) {
    searchText = value;

    if (debounce?.isActive ?? false) debounce!.cancel();

    debounce = Timer(Duration(milliseconds: 500), () async {
      try {
        isLoading(true);
        skip = 0;

        final data = await api.fetchProducts(query: value);

        productList.assignAll(data);
      } catch (e) {
        hasError(true);
      } finally {
        isLoading(false);
      }
    });
  }
}