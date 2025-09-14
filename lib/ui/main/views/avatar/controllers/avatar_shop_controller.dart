import 'dart:developer' as developer;
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:zuvo/ui/main/views/avatar/models/avatar_model.dart';
import 'package:zuvo/ui/main/views/avatar/models/payment_model.dart';
import '../../../../../data/api/exceptions.dart';
import '../../../../../data/services/interfaces/i_avatar_repository.dart';
import '../../../../../data/services/interfaces/i_payment_service.dart';
import '../../../../../utils/enums/enums.dart';

class AvatarShopController extends GetxController {
  static AvatarShopController get instance => Get.find();

  final IAvatarRepository _avatarRepository = Get.find<IAvatarRepository>();
  final IPaymentService _paymentService = Get.find<IPaymentService>();

  final RxBool _isLoading = false.obs;
  final RxBool _isConnecting = false.obs;
  final RxBool _isPurchasing = false.obs;
  final RxBool _isActivating = false.obs;
  final RxBool _isRefreshing = false.obs;

  final RxList<AvatarModel> _allAvatars = <AvatarModel>[].obs;
  final RxList<AvatarModel> _filteredAvatars = <AvatarModel>[].obs;
  final RxList<UserAvatarModel> _userAvatars = <UserAvatarModel>[].obs;
  final RxList<String> _availableTypes = <String>[].obs;

  final RxString _selectedType = 'all'.obs;
  final RxString _searchQuery = ''.obs;
  final RxBool _showAvailableOnly = false.obs;

  final RxString _errorMessage = ''.obs;
  final RxBool _hasError = false.obs;

  final RxInt _selectedAvatarIndex = 0.obs;
  final RxString _activeAvatarId = ''.obs;

  bool get isLoading => _isLoading.value;
  bool get isConnecting => _isConnecting.value;
  bool get isPurchasing => _isPurchasing.value;
  bool get isActivating => _isActivating.value;
  bool get isRefreshing => _isRefreshing.value;
  bool get isBusy => isLoading || isConnecting || isPurchasing || isActivating;

  List<AvatarModel> get alls => _allAvatars.toList();
  List<AvatarModel> get filteredAvatars => _filteredAvatars.toList();
  List<UserAvatarModel> get userAvatars => _userAvatars.toList();
  List<String> get availableTypes => _availableTypes.toList();

  String get selectedType => _selectedType.value;
  String get searchQuery => _searchQuery.value;
  bool get showAvailableOnly => _showAvailableOnly.value;

  String get errorMessage => _errorMessage.value;
  bool get hasError => _hasError.value;
  bool get hasData => _allAvatars.isNotEmpty;
  bool get isEmpty => _allAvatars.isEmpty && !isLoading;

  int get selectedAvatarIndex => _selectedAvatarIndex.value;
  String get activeAvatarId => _activeAvatarId.value;
  AvatarModel? get selectedAvatar =>
      _filteredAvatars.isNotEmpty &&
              _selectedAvatarIndex.value < _filteredAvatars.length
          ? _filteredAvatars[_selectedAvatarIndex.value]
          : null;

  bool get canPurchaseSelected =>
      selectedAvatar != null &&
      !isUserOwnsAvatar(selectedAvatar!.id) &&
      selectedAvatar!.available > 0;

  int get totalAvatarsOwned => _userAvatars.length;
  double get totalMoneySpent =>
      _userAvatars.fold(0.0, (sum, item) => sum + item.avatar.price);

  @override
  void onInit() {
    super.onInit();
    _initializeController();
  }

  @override
  void onReady() {
    super.onReady();
    loadInitialData();
  }

  void _initializeController() {
    _clearError();
    _logDebug('AvatarShopController initialized');
  }

  Future<void> loadInitialData() async {
    try {
      _setConnecting(true);
      _clearError();

      await Future.wait([
        loadAllAvatars(),
        loadUserAvatars(),
        loadAvatarTypes(),
      ]);

      _setConnecting(false);
      _logDebug('Initial data loaded successfully');
    } catch (e) {
      _setConnecting(false);
      _handleError('Failed to load initial data', e);
    }
  }

  Future<void> loadAllAvatars({bool silent = false}) async {
    try {
      if (!silent) _setLoading(true);
      _clearError();

      final avatars = await _avatarRepository.getAllAvatars();

      _allAvatars.assignAll(avatars);
      _applyFilters();

      if (!silent) _setLoading(false);
      _logDebug('Loaded ${avatars.length} avatars');
    } catch (e) {
      if (!silent) _setLoading(false);
      _handleError('Failed to load avatars', e);
    }
  }

  Future<void> loadUserAvatars({bool silent = false}) async {
    try {
      if (!silent) _setLoading(true);

      final userAvatars = await _avatarRepository.getMyAvatars();
      _userAvatars.assignAll(userAvatars);

      final activeAvatar = userAvatars.where((ua) => ua.isActive).firstOrNull;
      _activeAvatarId.value = activeAvatar?.avatar.id ?? '';

      if (!silent) _setLoading(false);
      _logDebug('Loaded ${userAvatars.length} user avatars');
    } catch (e) {
      if (!silent) _setLoading(false);
      _handleError('Failed to load your avatars', e);
    }
  }

  Future<void> loadAvatarTypes() async {
    try {
      final types = await _avatarRepository.getAvatarTypes();
      _availableTypes.assignAll(['all', ...types]);
      _logDebug('Loaded ${types.length} avatar types');
    } catch (e) {
      _logError('Failed to load avatar types: $e');
      _availableTypes.assignAll([
        'all',
        ...AvatarType.values.map((e) => e.name),
      ]);
    }
  }

  Future<AvatarModel?> getAvatarById(String id) async {
    try {
      return await _avatarRepository.getAvatarById(id);
    } catch (e) {
      _logError('Failed to get avatar by ID: $e');
      return null;
    }
  }

  void _applyFilters() {
    List<AvatarModel> filtered = List.from(_allAvatars);

    if (_selectedType.value != 'all') {
      filtered =
          filtered
              .where(
                (avatar) =>
                    avatar.avatarType.toLowerCase() ==
                    _selectedType.value.toLowerCase(),
              )
              .toList();
    }

    if (_searchQuery.value.isNotEmpty) {
      final query = _searchQuery.value.toLowerCase();
      filtered =
          filtered
              .where((avatar) => avatar.name.toLowerCase().contains(query))
              .toList();
    }

    if (_showAvailableOnly.value) {
      filtered = filtered.where((avatar) => avatar.available > 0).toList();
    }

    _filteredAvatars.assignAll(filtered);
    _logDebug('Applied filters: ${filtered.length} avatars match criteria');
  }

  void setTypeFilter(String type) {
    if (_selectedType.value != type) {
      _selectedType.value = type;
      _applyFilters();
      _logDebug('Type filter set to: $type');
    }
  }

  void setSearchQuery(String query) {
    if (_searchQuery.value != query) {
      _searchQuery.value = query;
      _applyFilters();
      _logDebug('Search query set to: $query');
    }
  }

  void toggleAvailabilityFilter() {
    _showAvailableOnly.value = !_showAvailableOnly.value;
    _applyFilters();
    _logDebug('Availability filter toggled: ${_showAvailableOnly.value}');
  }

  void clearFilters() {
    _selectedType.value = 'all';
    _searchQuery.value = '';
    _showAvailableOnly.value = false;
    _applyFilters();
    _logDebug('All filters cleared');
  }

  Future<PaymentResponse?> createPaymentLink(
    String avatarId, {
    String? returnUrl,
  }) async {
    try {
      _setPurchasing(true);
      _clearError();

      if (isUserOwnsAvatar(avatarId)) {
        _handleError('You already own this avatar', null);
        return null;
      }

      final avatar = _allAvatars.firstWhereOrNull((a) => a.id == avatarId);
      if (avatar == null || avatar.available <= 0) {
        _handleError('This avatar is no longer available', null);
        return null;
      }

      final paymentResponse = await _paymentService.createAvatarPaymentLink(
        avatarId: avatarId,
        returnUrl: returnUrl,
      );

      _setPurchasing(false);
      _logDebug('Payment link created for avatar: ${avatar.name}');

      return paymentResponse;
    } catch (e) {
      _setPurchasing(false);
      _handleError('Failed to create payment link', e);
      return null;
    }
  }

  Future<bool> startAvatarPurchase(String avatarId, {String? returnUrl}) async {
    try {
      final paymentResponse = await createPaymentLink(
        avatarId,
        returnUrl: returnUrl,
      );
      if (paymentResponse == null) return false;

      // Launch payment flow
      await _paymentService.launchPaymentFlow(paymentResponse.paymentLink);

      _logDebug('Payment flow launched for avatar: $avatarId');
      return true;
    } catch (e) {
      _handleError('Failed to start purchase flow', e);
      return false;
    }
  }

  Future<PaymentStatusResponse?> checkPaymentStatus(
    String transactionId,
  ) async {
    try {
      return await _paymentService.checkPaymentStatus(transactionId);
    } catch (e) {
      _logError('Failed to check payment status: $e');
      return null;
    }
  }

  Future<List<PaymentStatusResponse>> getPaymentHistory() async {
    try {
      return await _paymentService.getPaymentHistory();
    } catch (e) {
      _logError('Failed to get payment history: $e');
      return [];
    }
  }

  Future<bool> checkAvatarOwnership(String avatarId) async {
    try {
      return await _paymentService.doesUserOwnAvatar(avatarId);
    } catch (e) {
      _logError('Failed to check avatar ownership: $e');
      return false;
    }
  }

  void handlePaymentCallback(String callbackUrl) {
    try {
      _paymentService.handlePaymentCallback(callbackUrl);

      if (_paymentService.isPaymentSuccessful(callbackUrl)) {
        // Refresh data after successful payment
        loadUserAvatars(silent: true);
        loadAllAvatars(silent: true);

        Get.snackbar(
          'Success',
          'Avatar purchased successfully!',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Get.theme.colorScheme.primary.withValues(alpha: 0.1),
          colorText: Get.theme.colorScheme.primary,
        );
      } else {
        final paymentInfo = _paymentService.extractPaymentInfo(callbackUrl);
        final status = paymentInfo['status'] ?? 'failed';

        Get.snackbar(
          'Payment Failed',
          'Payment was $status. Please try again.',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Get.theme.colorScheme.error.withValues(alpha: 0.1),
          colorText: Get.theme.colorScheme.error,
        );
      }
    } catch (e) {
      _logError('Failed to handle payment callback: $e');
    }
  }

  Future<bool> activateAvatar(String avatarId) async {
    try {
      _setActivating(true);
      _clearError();

      if (!isUserOwnsAvatar(avatarId)) {
        _handleError('You do not own this avatar', null);
        return false;
      }

      await _avatarRepository.activateAvatar(avatarId);

      final updatedUserAvatars =
          _userAvatars.map((userAvatar) {
            return UserAvatarModel(
              id: userAvatar.id,
              avatar: userAvatar.avatar,
              purchasedAt: userAvatar.purchasedAt,
              isActive: userAvatar.avatar.id == avatarId,
            );
          }).toList();

      _userAvatars.assignAll(updatedUserAvatars);
      _activeAvatarId.value = avatarId;

      _setActivating(false);
      _logDebug('Successfully activated avatar: $avatarId');

      return true;
    } catch (e) {
      _setActivating(false);
      _handleError('Failed to activate avatar', e);
      return false;
    }
  }

  void setSelectedAvatarIndex(int index) {
    if (index >= 0 && index < _filteredAvatars.length) {
      _selectedAvatarIndex.value = index;
    }
  }

  bool isUserOwnsAvatar(String avatarId) {
    return _userAvatars.any((ua) => ua.avatar.id == avatarId);
  }

  bool isAvatarActive(String avatarId) {
    return _activeAvatarId.value == avatarId;
  }

  String getTypeDisplayName(String type) {
    switch (type.toLowerCase()) {
      case 'limited':
        return 'Limited Edition';
      case 'hot':
        return 'Hot';
      case 'normal':
        return 'Normal';
      case 'almost_gone':
        return 'Almost Gone';
      default:
        return type.capitalize ?? type;
    }
  }

  Future<void> refreshAll() async {
    try {
      _setRefreshing(true);
      await loadInitialData();
      _setRefreshing(false);
    } catch (e) {
      _setRefreshing(false);
      _handleError('Refresh failed', e);
    }
  }

  Future<void> onRefresh() async {
    await refreshAll();
  }

  void _setLoading(bool loading) {
    _isLoading.value = loading;
  }

  void _setConnecting(bool connecting) {
    _isConnecting.value = connecting;
  }

  void _setPurchasing(bool purchasing) {
    _isPurchasing.value = purchasing;
  }

  void _setActivating(bool activating) {
    _isActivating.value = activating;
  }

  void _setRefreshing(bool refreshing) {
    _isRefreshing.value = refreshing;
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

    Get.snackbar(
      'Error',
      finalMessage,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Get.theme.colorScheme.error.withValues(alpha: 0.1),
      colorText: Get.theme.colorScheme.error,
    );
  }

  void _logDebug(String message) {
    if (kDebugMode) {
      developer.log(' [AvatarShop] $message', name: 'AvatarShopController');
    }
  }

  void _logError(String message) {
    developer.log(
      '[AvatarShop] $message',
      name: 'AvatarShopController',
      level: 1000,
    );
  }

  @override
  void onClose() {
    _logDebug('AvatarShopController disposed');
    super.onClose();
  }
}
