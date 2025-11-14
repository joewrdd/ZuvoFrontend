import 'dart:developer' as developer;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:zuvo/ui/main/views/avatar/models/avatar_model.dart';
import 'package:zuvo/ui/main/views/avatar/controllers/avatar_shop_controller.dart';
import 'package:zuvo/utils/constants/colors.dart';
import '../../../../../data/api/exceptions.dart';
import '../../../../../data/services/interfaces/i_avatar_repository.dart';
import '../../../../../data/services/interfaces/i_payment_service.dart';
import '../../../../../utils/handlers/payment_callback_handler.dart';
import '../../../../../utils/handlers/deep_link_handler.dart';

class AvatarBuyDetailsController extends GetxController {
  final AvatarModel avatar;

  AvatarBuyDetailsController(this.avatar);

  final IAvatarRepository _avatarRepository = Get.find<IAvatarRepository>();
  final IPaymentService _paymentService = Get.find<IPaymentService>();

  final RxBool _isLoading = false.obs;
  final RxBool _isPurchasing = false.obs;
  final RxBool _isCheckingOwnership = false.obs;
  final RxBool _alreadyOwned = false.obs;

  final RxString _errorMessage = ''.obs;
  final RxBool _hasError = false.obs;

  // Getters
  bool get isLoading => _isLoading.value;
  bool get isPurchasing => _isPurchasing.value;
  bool get isCheckingOwnership => _isCheckingOwnership.value;
  bool get alreadyOwned => _alreadyOwned.value;
  bool get hasError => _hasError.value;
  String get errorMessage => _errorMessage.value;

  bool get canPurchase =>
      avatar.available > 0 && !alreadyOwned && !isPurchasing;
  bool get isSoldOut => avatar.available <= 0;

  @override
  void onInit() {
    super.onInit();
    _initializeController();
  }

  @override
  void onReady() {
    super.onReady();
    checkOwnership();
  }

  void _initializeController() {
    _clearError();
    _logDebug(
      'AvatarBuyDetailsController initialized for avatar: ${avatar.name}',
    );
  }

  Future<void> checkOwnership() async {
    try {
      _setCheckingOwnership(true);
      _clearError();

      final ownsAvatar = await _paymentService.doesUserOwnAvatar(avatar.id);
      _alreadyOwned.value = ownsAvatar;

      _setCheckingOwnership(false);
      _logDebug('Ownership check complete: $ownsAvatar');
    } catch (e) {
      _setCheckingOwnership(false);
      _logError('Failed to check ownership: $e');
      _alreadyOwned.value = false;
    }
  }

  Future<bool> startPurchase() async {
    try {
      if (!canPurchase) {
        _handleError('Cannot purchase this avatar', null);
        return false;
      }

      _setPurchasing(true);
      _clearError();

      final stillOwns = await _paymentService.doesUserOwnAvatar(avatar.id);
      if (stillOwns) {
        _alreadyOwned.value = true;
        _setPurchasing(false);
        _handleError('You already own this avatar', null);
        return false;
      }

      final latestAvatar = await _avatarRepository.getAvatarById(avatar.id);
      if (latestAvatar.available <= 0) {
        _setPurchasing(false);
        _handleError('This avatar is no longer available', null);
        return false;
      }

      final paymentResponse = await _paymentService.createAvatarPaymentLink(
        avatarId: avatar.id,
        returnUrl: 'zuvo://payment-success?avatar_id=${avatar.id}',
      );

      PaymentCallbackHandler.markPaymentPending(
        avatar.id,
        paymentResponse.transactionId,
      );

      DeepLinkHandler.markPaymentFlowStarted();

      await _paymentService.launchPaymentFlow(paymentResponse.paymentLink);

      _setPurchasing(false);
      _logDebug('Payment flow launched for avatar: ${avatar.name}');

      Get.snackbar(
        'Payment Started',
        'Complete payment in browser. App will detect success automatically.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Get.theme.colorScheme.primary.withValues(alpha: 0.1),
        colorText: Get.theme.colorScheme.primary,
        duration: const Duration(seconds: 4),
      );

      return true;
    } catch (e) {
      _setPurchasing(false);
      _handleError('Failed to start purchase', e);
      return false;
    }
  }

  Future<void> refreshAvatarData() async {
    try {
      _setLoading(true);
      _clearError();

      await _avatarRepository.getAvatarById(avatar.id);
      _logDebug('Avatar data refreshed');
      await checkOwnership();
      _setLoading(false);
    } catch (e) {
      _setLoading(false);
      _handleError('Failed to refresh avatar data', e);
    }
  }

  void handlePurchaseSuccess() {
    _alreadyOwned.value = true;
    _clearError();

    if (Get.isRegistered<AvatarShopController>()) {
      final shopController = Get.find<AvatarShopController>();
      shopController.loadUserAvatars(silent: true);
      shopController.loadAllAvatars(silent: true);
    }

    Get.snackbar(
      'Purchase Successful!',
      'Welcome to your new avatar: ${avatar.name}',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: ConstantColors.primary,
      colorText: ConstantColors.white,
      duration: const Duration(seconds: 4),
    );

    _logDebug('Purchase completed successfully for avatar: ${avatar.name}');
  }

  void handlePurchaseFailure(String? reason) {
    _clearError();

    final errorMsg = reason ?? 'Payment was unsuccessful. Please try again.';

    Get.snackbar(
      'Purchase Failed',
      errorMsg,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: ConstantColors.error.withValues(alpha: 0.1),
      colorText: ConstantColors.error,
      duration: const Duration(seconds: 4),
      icon: const Icon(
        LucideIcons.messageCircleWarning,
        color: ConstantColors.error,
      ),
    );

    _logError('Purchase failed for avatar: ${avatar.name}, reason: $errorMsg');
  }

  String getAvailabilityText() {
    if (alreadyOwned) {
      return 'You own this avatar';
    } else if (isSoldOut) {
      return 'Sold out';
    } else if (avatar.available <= 5) {
      return 'Only ${avatar.available} left!';
    } else {
      return '${avatar.available} available';
    }
  }

  Color getAvailabilityColor() {
    if (alreadyOwned) {
      return Get.theme.colorScheme.primary;
    } else if (isSoldOut) {
      return Get.theme.colorScheme.error;
    } else if (avatar.available <= 5) {
      return Get.theme.colorScheme.tertiary;
    } else {
      return Get.theme.colorScheme.onSurface;
    }
  }

  void _setLoading(bool loading) {
    _isLoading.value = loading;
  }

  void _setPurchasing(bool purchasing) {
    _isPurchasing.value = purchasing;
  }

  void _setCheckingOwnership(bool checking) {
    _isCheckingOwnership.value = checking;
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
      duration: const Duration(seconds: 3),
    );
  }

  void _logDebug(String message) {
    if (kDebugMode) {
      developer.log(
        '[AvatarBuyDetails] $message',
        name: 'AvatarBuyDetailsController',
      );
    }
  }

  void _logError(String message) {
    developer.log(
      '[AvatarBuyDetails] $message',
      name: 'AvatarBuyDetailsController',
      level: 1000,
    );
  }

  @override
  void onClose() {
    _logDebug('AvatarBuyDetailsController disposed');
    super.onClose();
  }
}
