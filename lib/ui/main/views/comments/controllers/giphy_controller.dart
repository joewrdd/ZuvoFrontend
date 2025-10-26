import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:giphy_get/giphy_get.dart';
import 'package:zuvo/utils/http/giphy_http.dart';

class GiphyController extends GetxController {
  static GiphyController get instance => Get.find();

  final GiphyService _giphyService = GiphyService();

  final RxList<GiphyGif> gifs = <GiphyGif>[].obs;
  final RxBool isLoading = false.obs;
  final RxString currentQuery = ''.obs;
  final RxInt offset = 0.obs;
  final int limit = 20;

  @override
  void onInit() {
    super.onInit();
    _giphyService.initialize();
    loadTrendingGifs();
  }

  Future<void> loadTrendingGifs() async {
    if (isLoading.value) return;

    try {
      isLoading.value = true;
      offset.value = 0;
      gifs.clear();

      final newGifs = await _giphyService.getTrendingGifs(
        limit: limit,
        offset: offset.value,
      );

      gifs.assignAll(newGifs);
      currentQuery.value = '';
      offset.value = limit;
    } catch (e) {
      if (kDebugMode) {
        print('Error Loading Trending GIFs: $e');
      }
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> searchGifs(String query) async {
    if (isLoading.value || query.trim().isEmpty) return;

    try {
      isLoading.value = true;
      offset.value = 0;
      gifs.clear();

      final newGifs = await _giphyService.searchGifs(
        query,
        limit: limit,
        offset: offset.value,
      );

      gifs.assignAll(newGifs);
      currentQuery.value = query;
      offset.value = limit;
    } catch (e) {
      if (kDebugMode) {
        print('Error Searching GIFs: $e');
      }
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> loadMoreGifs() async {
    if (isLoading.value) return;

    try {
      isLoading.value = true;

      List<GiphyGif> newGifs;
      if (currentQuery.value.isEmpty) {
        newGifs = await _giphyService.getTrendingGifs(
          limit: limit,
          offset: offset.value,
        );
      } else {
        newGifs = await _giphyService.searchGifs(
          currentQuery.value,
          limit: limit,
          offset: offset.value,
        );
      }

      gifs.addAll(newGifs);
      offset.value += limit;
    } catch (e) {
      if (kDebugMode) {
        print('Error Loading More GIFs: $e');
      }
    } finally {
      isLoading.value = false;
    }
  }

  void clearSearch() {
    currentQuery.value = '';
    loadTrendingGifs();
  }
}
