import 'dart:developer' as developer;
import 'package:flutter/foundation.dart';
import 'payment_callback_handler.dart';

class DeepLinkHandler {
  static DateTime? _lastPaymentTime;
  static bool _isProcessingPaymentReturn = false;

  /// Initialize deep link handling
  static void initialize() {
    _logDebug('Deep link handler initialized');
    // For now, we'll rely on app lifecycle detection instead of native channels
    // The URL scheme configuration will work, but we'll handle detection via app resume
  }

  /// Mark that a payment flow was just started
  static void markPaymentFlowStarted() {
    _lastPaymentTime = DateTime.now();
    _logDebug('Payment flow started, marking timestamp');
  }

  /// Handle when app resumes - this could be from a deep link
  static Future<void> handleAppResume() async {
    _logDebug('App resumed - checking for payment completion via deep link');

    // Check if we recently started a payment flow
    if (_lastPaymentTime != null) {
      final timeSincePayment = DateTime.now().difference(_lastPaymentTime!);

      if (timeSincePayment.inMinutes < 10 && !_isProcessingPaymentReturn) {
        _isProcessingPaymentReturn = true;
        _logDebug(
          'App resumed within ${timeSincePayment.inSeconds}s of payment start - likely returning from payment',
        );

        // Wait a moment for app to fully resume
        await Future.delayed(const Duration(milliseconds: 500));

        // Show user-friendly notification and trigger payment check
        PaymentCallbackHandler.showPaymentProcessingNotification();
        await PaymentCallbackHandler.manualRefresh();

        // Reset processing flag after a delay
        Future.delayed(const Duration(seconds: 30), () {
          _isProcessingPaymentReturn = false;
        });
      } else {
        _logDebug(
          'App resumed but either too long ago (${timeSincePayment.inMinutes}min) or already processing',
        );
        // Still trigger a basic check
        await PaymentCallbackHandler.manualRefresh();
      }
    } else {
      _logDebug('App resumed but no recent payment flow detected');
    }
  }

  // Logging methods
  static void _logDebug(String message) {
    if (kDebugMode) {
      developer.log('[DeepLink] $message', name: 'DeepLinkHandler');
    }
  }
}
