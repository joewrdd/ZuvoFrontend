import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LiquidPullRefreshController extends GetxController {
  static LiquidPullRefreshController get instance => Get.find();

  RxBool isLoadingMore = false.obs;
  ScrollController scrollController = ScrollController();

  @override
  void onInit() {
    super.onInit();
    scrollController.addListener(_scrollListener);
  }

  void _scrollListener() {
    if (scrollController.position.pixels >=
        scrollController.position.maxScrollExtent - 200) {
      loadMore();
    }
  }

  Future<void> loadMore() async {
    if (isLoadingMore.value) return;

    isLoadingMore.value = true;
    // TODO: Simulate API Call
    await Future.delayed(const Duration(seconds: 5));
    isLoadingMore.value = false;
  }

  @override
  void onClose() {
    scrollController.dispose();
    super.onClose();
  }
}
