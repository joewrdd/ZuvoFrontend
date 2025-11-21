import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:zuvo/data/services/interfaces/i_user_repository.dart';
import 'package:zuvo/ui/main/views/auth/models/user_model.dart';
import 'package:zuvo/utils/logging/logger.dart';

class CustomSearchController extends GetxController {
  static CustomSearchController get instance => Get.find();

  final IUserRepository _userRepository = Get.find<IUserRepository>();

  late TextEditingController textController;
  late FocusNode focusNode;
  RxBool isFocused = false.obs;

  RxString searchQuery = ''.obs;
  RxBool isSearching = false.obs;
  RxBool hasSearchResults = false.obs;
  RxList<UserModel> searchResults = <UserModel>[].obs;
  RxnString searchError = RxnString();

  Timer? _debounceTimer;
  static const Duration searchDebounceTime = Duration(milliseconds: 500);

  @override
  void onInit() {
    super.onInit();
    textController = TextEditingController();
    focusNode = FocusNode();

    focusNode.addListener(() {
      isFocused.value = focusNode.hasFocus;
    });

    textController.addListener(_onSearchTextChanged);
  }

  void _onSearchTextChanged() {
    final query = textController.text.trim();
    searchQuery.value = query;

    _debounceTimer?.cancel();

    if (query.isEmpty) {
      _clearSearch();
      return;
    }

    _debounceTimer = Timer(searchDebounceTime, () {
      _performSearch(query);
    });
  }

  Future<void> _performSearch(String query) async {
    if (query.length < 2) return;

    try {
      isSearching.value = true;
      searchError.value = null;

      final response = await _userRepository.searchUsers(query, limit: 50);

      final userList =
          response.map((json) => UserModel.fromJson(json)).toList();

      searchResults.value = userList;
      hasSearchResults.value = userList.isNotEmpty;

      LoggerHelper.info('Found ${userList.length} users for query: $query');
    } catch (e) {
      searchError.value = 'Failed to search users';
      searchResults.clear();
      hasSearchResults.value = false;
      LoggerHelper.error('Error searching users', e);
    } finally {
      isSearching.value = false;
    }
  }

  void _clearSearch() {
    searchResults.clear();
    hasSearchResults.value = false;
    searchError.value = null;
    isSearching.value = false;
  }

  void handleCancel() {
    textController.clear();
    focusNode.unfocus();
    _clearSearch();
  }

  void clearSearchResults() {
    _clearSearch();
  }

  bool get shouldShowUserResults =>
      searchQuery.value.isNotEmpty &&
      (hasSearchResults.value || isSearching.value);

  @override
  void onClose() {
    _debounceTimer?.cancel();
    textController.dispose();
    focusNode.dispose();
    super.onClose();
  }
}
