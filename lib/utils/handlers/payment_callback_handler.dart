import 'dart:developer' as developer;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:zuvo/utils/constants/colors.dart';
import '../../ui/main/views/avatar/controllers/avatar_shop_controller.dart';
import '../../ui/main/views/avatar/controllers/avatar_buy_details_controller.dart';
import '../../data/services/interfaces/i_payment_service.dart';

class PaymentCallbackHandler {
  static const String _pendingPaymentKey = 'pending_payment';
  static const String _notificationShownKey = 'payment_notification_shown';
  static bool _isChecking = false;

  /// Initialize payment callback handling
  static void initialize() {
    // This will be called when the app starts or resumes
    _checkPendingPayment();
  }

  /// Call this when a payment flow is started
  static void markPaymentPending(String avatarId, String transactionId) {
    // Store the pending payment info locally
    final pendingPayment = {
      'avatar_id': avatarId,
      'transaction_id': transactionId,
      'timestamp': DateTime.now().millisecondsSinceEpoch,
    };

    GetStorage().write(_pendingPaymentKey, pendingPayment);
    GetStorage().remove(_notificationShownKey); // Reset notification flag
    _logDebug('Marked payment as pending: $avatarId - $transactionId');
  }

  /// Call this when the app resumes (comes back from background)
  static void handleAppResume() {
    _logDebug('App resumed - checking for pending payments');

    // Prevent duplicate checks running at the same time
    if (_isChecking) {
      _logDebug('Already checking payment, skipping duplicate call');
      return;
    }

    // Show user notification if there's a pending payment (only once)
    final pendingPayment = GetStorage().read(_pendingPaymentKey);
    final notificationAlreadyShown =
        GetStorage().read(_notificationShownKey) == true;

    if (pendingPayment != null && !notificationAlreadyShown) {
      GetStorage().write(_notificationShownKey, true);
      showPaymentProcessingNotification();
    }

    // Immediate check when app resumes (user likely just returned from payment)
    _checkPendingPayment();

    // Schedule additional checks in case of timing delays
    _scheduleRetryChecks();
  }

  /// Check if there's a pending payment and verify its status
  static Future<void> _checkPendingPayment() async {
    try {
      final pendingPayment = GetStorage().read(_pendingPaymentKey);

      if (pendingPayment == null) {
        _logDebug('No pending payment found');
        _isChecking = false;
        return;
      }

      _isChecking = true;

      final avatarId = pendingPayment['avatar_id'] as String?;
      final transactionId = pendingPayment['transaction_id'] as String?;
      final timestamp = pendingPayment['timestamp'] as int?;

      if (avatarId == null || transactionId == null || timestamp == null) {
        _logError('Invalid pending payment data: $pendingPayment');
        _clearPendingPayment();
        return;
      }

      // Check if payment is too old (more than 1 hour)
      final paymentTime = DateTime.fromMillisecondsSinceEpoch(timestamp);
      final now = DateTime.now();
      if (now.difference(paymentTime).inHours > 1) {
        _logDebug('Payment too old, clearing: $transactionId');
        _clearPendingPayment();
        return;
      }

      _logDebug('Checking payment status for transaction: $transactionId');
      await _verifyPaymentStatusWithRetry(
        avatarId,
        transactionId,
        maxRetries: 1,
      );
    } catch (e) {
      _logError('Error checking pending payment: $e');
      _isChecking = false;
    }
  }

  /// Verify the payment status with the backend with retry logic
  static Future<void> _verifyPaymentStatusWithRetry(
    String avatarId,
    String transactionId, {
    int maxRetries = 3,
  }) async {
    try {
      // Wait for services to be registered (during app initialization)
      for (int i = 0; i < 5; i++) {
        if (Get.isRegistered<IPaymentService>()) break;
        _logDebug('Waiting for payment service to be registered... ($i/5)');
        await Future.delayed(const Duration(seconds: 1));
      }

      if (!Get.isRegistered<IPaymentService>()) {
        _logError('Payment service not registered after waiting');
        return;
      }

      final paymentService = Get.find<IPaymentService>();

      for (int attempt = 1; attempt <= maxRetries; attempt++) {
        try {
          _logDebug(
            'Payment verify attempt $attempt/$maxRetries for $transactionId',
          );

          // Use verifyPayment which checks directly with Dodo API
          final paymentStatus = await paymentService.verifyPayment(
            transactionId,
          );

          _logDebug(
            'Payment status for $transactionId: ${paymentStatus.status}',
          );

          if (paymentStatus.isSucceeded) {
            // Payment successful!
            _handlePaymentSuccess(avatarId, transactionId);
            return; // Success, stop retrying
          } else if (paymentStatus.isFailed || paymentStatus.isCancelled) {
            // Payment failed
            _handlePaymentFailure(
              avatarId,
              transactionId,
              paymentStatus.failureReason,
            );
            return; // Failed, stop retrying
          } else {
            // Payment still pending
            _logDebug(
              'Payment still pending: $transactionId (attempt $attempt/$maxRetries)',
            );

            // If not the last attempt, wait before retrying
            if (attempt < maxRetries) {
              final waitTime = attempt * 2; // 2, 4, 6 seconds
              _logDebug('Waiting ${waitTime}s before retry...');
              await Future.delayed(Duration(seconds: waitTime));
            }
          }
        } catch (e) {
          _logError('Error on attempt $attempt/$maxRetries: $e');

          // If not the last attempt, wait before retrying
          if (attempt < maxRetries) {
            final waitTime = attempt * 3; // 3, 6, 9 seconds
            _logDebug('Waiting ${waitTime}s before retry due to error...');
            await Future.delayed(Duration(seconds: waitTime));
          } else {
            _logError('All retry attempts failed for payment status check');
            // Don't clear pending payment on error - might be network issue
          }
        }
      }
    } catch (e) {
      _logError('Critical error in payment verification: $e');
      // Don't clear pending payment on error - might be network issue
    }
  }

  /// Schedule retry checks with exponential backoff for recent payments
  static void _scheduleRetryChecks() {
    final pendingPayment = GetStorage().read(_pendingPaymentKey);
    if (pendingPayment == null) return;

    final timestamp = pendingPayment['timestamp'] as int?;
    final transactionId = pendingPayment['transaction_id'] as String?;
    if (timestamp == null || transactionId == null) return;

    final paymentTime = DateTime.fromMillisecondsSinceEpoch(timestamp);
    final timeSincePayment = DateTime.now().difference(paymentTime);

    // Only do aggressive retries for payments started in the last 10 minutes
    if (timeSincePayment.inMinutes > 10) {
      _logDebug(
        'Payment too old for aggressive retries: ${timeSincePayment.inMinutes} minutes',
      );
      return;
    }

    _logDebug('Scheduling aggressive retry checks for recent payment');

    // Check with 2 retries in 8 seconds
    Future.delayed(const Duration(seconds: 8), () {
      // Skip if success already shown
      if (GetStorage().read('success_shown_$transactionId') == true) return;

      final currentPending = GetStorage().read(_pendingPaymentKey);
      if (currentPending == null) return; // Payment already completed

      final avatarId = currentPending['avatar_id'] as String?;
      if (avatarId != null) {
        _verifyPaymentStatusWithRetry(avatarId, transactionId, maxRetries: 2);
      }
    });

    // Final check in 20 seconds
    Future.delayed(const Duration(seconds: 20), () {
      // Skip if success already shown
      if (GetStorage().read('success_shown_$transactionId') == true) return;

      final currentPending = GetStorage().read(_pendingPaymentKey);
      if (currentPending == null) return; // Payment already completed

      final avatarId = currentPending['avatar_id'] as String?;
      if (avatarId != null) {
        _verifyPaymentStatusWithRetry(avatarId, transactionId, maxRetries: 1);
      }
    });
  }

  /// Handle successful payment
  static void _handlePaymentSuccess(String avatarId, String transactionId) {
    _logDebug('Payment successful for avatar: $avatarId');

    // Prevent multiple success notifications for the same payment
    final successKey = 'success_shown_$transactionId';
    final alreadyShown = GetStorage().read(successKey) ?? false;

    if (alreadyShown) {
      _logDebug('Success already shown for transaction: $transactionId');
      return;
    }

    // Mark success as shown
    GetStorage().write(successKey, true);

    // Clear pending payment
    _clearPendingPayment();

    // Update controllers if they exist
    _updateControllers(avatarId, true, null);
  }

  /// Handle failed payment
  static void _handlePaymentFailure(
    String avatarId,
    String transactionId,
    String? reason,
  ) {
    _logDebug('Payment failed for avatar: $avatarId, reason: $reason');

    // Clear pending payment
    _clearPendingPayment();

    // Update controllers if they exist
    _updateControllers(avatarId, false, reason);

    // Show error message
    final errorMsg = reason ?? 'Payment was unsuccessful. Please try again.';
    Get.snackbar(
      'Purchase Failed',
      errorMsg,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Get.theme.colorScheme.error.withValues(alpha: 0.1),
      colorText: Get.theme.colorScheme.error,
      duration: const Duration(seconds: 4),
    );
  }

  /// Update relevant controllers
  static void _updateControllers(
    String avatarId,
    bool success,
    String? failureReason,
  ) {
    // Update shop controller to refresh data
    if (Get.isRegistered<AvatarShopController>()) {
      final shopController = Get.find<AvatarShopController>();
      shopController.loadUserAvatars(silent: true);
      shopController.loadAllAvatars(silent: true);
      _logDebug('Updated AvatarShopController');
    }

    // Update buy details controller if it exists for this avatar
    try {
      final buyDetailsController = Get.find<AvatarBuyDetailsController>();
      if (buyDetailsController.avatar.id == avatarId) {
        if (success) {
          buyDetailsController.handlePurchaseSuccess();
        } else {
          buyDetailsController.handlePurchaseFailure(failureReason);
        }
        _logDebug('Updated AvatarBuyDetailsController');
      }
    } catch (e) {
      // Buy details controller might not exist - that's ok
      _logDebug('Buy details controller not found or different avatar');
    }
  }

  /// Clear pending payment data
  static void _clearPendingPayment() {
    GetStorage().remove(_pendingPaymentKey);
    GetStorage().remove(_notificationShownKey);
    _isChecking = false;
    _logDebug('Cleared pending payment data');
  }

  /// Show notification to user that payment is being processed
  static void showPaymentProcessingNotification() {
    Get.snackbar(
      'Checking Payment...',
      'Please wait while we verify your purchase',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: ConstantColors.primary.withValues(alpha: 0.9),
      colorText: ConstantColors.white,
      duration: const Duration(seconds: 3),
      icon: const Icon(LucideIcons.loader, color: ConstantColors.white),
      margin: const EdgeInsets.all(16),
    );
    _logDebug('Showed automatic payment verification notification');
  }

  /// Manual refresh - call this if user pulls to refresh after payment
  static Future<void> manualRefresh() async {
    _logDebug('Manual refresh requested');
    await _checkPendingPayment();

    // Also schedule retry checks if payment is still pending
    final pendingPayment = GetStorage().read(_pendingPaymentKey);
    if (pendingPayment != null) {
      _logDebug(
        'Payment still pending after manual refresh, scheduling retries',
      );
      _scheduleRetryChecks();
    }
  }

  // Logging methods
  static void _logDebug(String message) {
    if (kDebugMode) {
      developer.log(
        '[PaymentCallback] $message',
        name: 'PaymentCallbackHandler',
      );
    }
  }

  static void _logError(String message) {
    developer.log(
      '[PaymentCallback] $message',
      name: 'PaymentCallbackHandler',
      level: 1000,
    );
  }
}
