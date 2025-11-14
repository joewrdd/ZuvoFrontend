import 'dart:developer' as developer;
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:zuvo/ui/main/views/avatar/models/avatar_model.dart';
import 'package:zuvo/utils/helpers/helper.dart';
import '../../../../../data/services/interfaces/i_avatar_repository.dart';
import '../../../../../data/api/exceptions.dart';

enum AvatarTab { outfits, favorites }

class TabItem {
  final String label;
  final AvatarTab tab;

  const TabItem({required this.label, required this.tab});
}

class AvatarEditController extends GetxController {
  static AvatarEditController get instance => Get.find();

  final IAvatarRepository _avatarRepository = Get.find<IAvatarRepository>();

  final RxInt _selectedTabIndex = 0.obs;
  final RxInt _hoveredTabIndex = (-1).obs;
  final RxList<UserAvatarModel> _myAvatars = <UserAvatarModel>[].obs;
  final RxList<UserAvatarModel> _favoriteAvatars = <UserAvatarModel>[].obs;
  final Rx<UserAvatarModel?> _currentlyWearing = Rx<UserAvatarModel?>(null);
  final Rx<UserAvatarModel?> _selectedAvatar = Rx<UserAvatarModel?>(null);
  final RxBool _isLoading = false.obs;
  final RxBool _isSaving = false.obs;
  final RxString _errorMessage = ''.obs;
  final RxBool _hasError = false.obs;

  final List<TabItem> tabs = const [
    TabItem(label: 'Outfits', tab: AvatarTab.outfits),
    TabItem(label: 'Favorites', tab: AvatarTab.favorites),
  ];

  // Getters
  int get selectedTabIndex => _selectedTabIndex.value;
  int get hoveredTabIndex => _hoveredTabIndex.value;
  AvatarTab get selectedTab => tabs[selectedTabIndex].tab;
  List<UserAvatarModel> get myAvatars => _myAvatars;
  List<UserAvatarModel> get favoriteAvatars => _favoriteAvatars;
  UserAvatarModel? get currentlyWearing => _currentlyWearing.value;
  UserAvatarModel? get selectedAvatar => _selectedAvatar.value;
  bool get isLoading => _isLoading.value;
  bool get isSaving => _isSaving.value;
  bool get hasError => _hasError.value;
  String get errorMessage => _errorMessage.value;
  bool get hasChanges =>
      _selectedAvatar.value?.id != _currentlyWearing.value?.id;

  @override
  void onInit() {
    super.onInit();
    _initializeController();
  }

  @override
  void onReady() {
    super.onReady();
    loadMyAvatars();
  }

  void _initializeController() {
    _clearError();
    _logDebug('AvatarEditController initialized');
  }

  Future<void> loadMyAvatars() async {
    try {
      _setLoading(true);
      _clearError();

      final avatars = await _avatarRepository.getMyAvatars();
      _myAvatars.assignAll(avatars);

      final currentWearing = avatars.where((a) => a.isActive).firstOrNull;
      _currentlyWearing.value = currentWearing;
      _selectedAvatar.value = currentWearing;

      if (currentWearing != null) {
        HelperFunctions.saveCurrentAvatarPath(currentWearing.avatar.imageUrl);
      }

      _favoriteAvatars.assignAll(avatars.take(5).toList());

      _setLoading(false);
      _logDebug('Loaded ${avatars.length} user avatars');
    } catch (e) {
      _setLoading(false);
      _handleError('Failed to load avatars', e);
    }
  }

  void selectAvatar(UserAvatarModel avatar) {
    _selectedAvatar.value = avatar;
    _logDebug('Selected avatar: ${avatar.avatar.name}');
  }

  Future<bool> saveAvatarChanges() async {
    if (!hasChanges || _selectedAvatar.value == null) {
      _logDebug('No changes to save');
      return false;
    }

    try {
      _setSaving(true);
      _clearError();

      await _avatarRepository.activateAvatar(_selectedAvatar.value!.avatar.id);

      _updateLocalActiveState(_selectedAvatar.value!);

      _setSaving(false);
      _logDebug('Avatar changes saved successfully');

      return true;
    } catch (e) {
      _setSaving(false);
      _handleError('Failed to save avatar changes', e);
      return false;
    }
  }

  void _updateLocalActiveState(UserAvatarModel newActive) {
    for (int i = 0; i < _myAvatars.length; i++) {
      if (_myAvatars[i].id == newActive.id) {
        _myAvatars[i] = UserAvatarModel(
          id: _myAvatars[i].id,
          avatar: _myAvatars[i].avatar,
          purchasedAt: _myAvatars[i].purchasedAt,
          isActive: true,
        );
      } else if (_myAvatars[i].isActive) {
        _myAvatars[i] = UserAvatarModel(
          id: _myAvatars[i].id,
          avatar: _myAvatars[i].avatar,
          purchasedAt: _myAvatars[i].purchasedAt,
          isActive: false,
        );
      }
    }
    _currentlyWearing.value = newActive;

    HelperFunctions.saveCurrentAvatarPath(newActive.avatar.imageUrl);
  }

  void selectTab(int index) {
    if (index >= 0 && index < tabs.length) {
      _selectedTabIndex.value = index;
    }
  }

  void setHoveredTab(int index) {
    _hoveredTabIndex.value = index;
  }

  void clearHoveredTab() {
    _hoveredTabIndex.value = -1;
  }

  bool isTabActive(int index) => selectedTabIndex == index;
  bool isTabHovered(int index) => hoveredTabIndex == index;

  // State setters
  void _setLoading(bool loading) {
    _isLoading.value = loading;
  }

  void _setSaving(bool saving) {
    _isSaving.value = saving;
  }

  void _clearError() {
    _hasError.value = false;
    _errorMessage.value = '';
  }

  void _setError(String message) {
    _hasError.value = true;
    _errorMessage.value = message;
  }

  void _handleError(String message, dynamic error) {
    String finalMessage = message;

    if (error is AppException) {
      finalMessage = error.toString();
    } else if (error is BadRequestException) {
      finalMessage = 'Invalid request. Please try again.';
    } else if (error is UnauthorisedException) {
      finalMessage = 'Please login to continue.';
    } else if (error is FetchDataException) {
      finalMessage = 'Connection error. Please check your internet.';
    }

    _setError(finalMessage);
    _logError('$message: $error');
  }

  void _logDebug(String message) {
    if (kDebugMode) {
      developer.log('[AvatarEdit] $message', name: 'AvatarEditController');
    }
  }

  void _logError(String message) {
    developer.log(
      '[AvatarEdit] $message',
      name: 'AvatarEditController',
      level: 1000,
    );
  }

  @override
  void onClose() {
    _logDebug('AvatarEditController disposed');
    super.onClose();
  }
}
