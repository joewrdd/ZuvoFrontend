import 'package:flutter/foundation.dart';

import '../../ui/main/views/avatar/models/payment_model.dart';
import '../../utils/device/device_utility.dart';
import 'interfaces/i_payment_service.dart';
import 'interfaces/i_avatar_repository.dart';

class PaymentService implements IPaymentService {
  final IAvatarRepository _avatarRepository;

  PaymentService(this._avatarRepository);

  @override
  Future<PaymentResponse> createAvatarPaymentLink({
    required String avatarId,
    String? returnUrl,
  }) async {
    final String defaultReturnUrl =
        DeviceUtils.isIOS()
            ? 'zuvo://payment-status'
            : DeviceUtils.isAndroid()
            ? 'zuvo://payment-status'
            : returnUrl ?? 'http://localhost:3000/payment-status';

    final request = PaymentRequest(
      avatarId: avatarId,
      returnUrl: returnUrl ?? defaultReturnUrl,
    );

    return await _avatarRepository.createPaymentLink(request);
  }

  @override
  Future<PaymentStatusResponse> checkPaymentStatus(String transactionId) async {
    return await _avatarRepository.getPaymentStatus(transactionId);
  }

  @override
  Future<PaymentStatusResponse> verifyPayment(String transactionId) async {
    return await _avatarRepository.verifyPayment(transactionId);
  }

  @override
  Future<List<PaymentStatusResponse>> getPaymentHistory() async {
    return await _avatarRepository.getMyPayments();
  }

  @override
  Future<bool> doesUserOwnAvatar(String avatarId) async {
    final response = await _avatarRepository.checkAvatarOwnership(avatarId);
    return response.ownsAvatar;
  }

  @override
  Future<void> launchPaymentFlow(String paymentLink) async {
    try {
      DeviceUtils.launchUrl(paymentLink);
    } catch (e) {
      throw Exception('Could not launch payment URL: $paymentLink. Error: $e');
    }
  }

  @override
  Future<void> handlePaymentCallback(String callbackUrl) async {
    final paymentInfo = extractPaymentInfo(callbackUrl);
    final paymentId = paymentInfo['payment_id'];
    final status = paymentInfo['status'];

    if (paymentId != null) {
      // TODO: Update Local State,
      // Showing Success/Failure Messages, Refreshing Avatar List, etc.
      if (kDebugMode) {
        print('Payment Callback Received - ID: $paymentId, Status: $status');
      }
    }
  }

  @override
  bool isPaymentSuccessful(String callbackUrl) {
    final paymentInfo = extractPaymentInfo(callbackUrl);
    return paymentInfo['status'] == 'succeeded';
  }

  @override
  Map<String, String?> extractPaymentInfo(String callbackUrl) {
    final Uri uri = Uri.parse(callbackUrl);

    return {
      'payment_id': uri.queryParameters['payment_id'],
      'status': uri.queryParameters['status'],
      'transaction_id': uri.queryParameters['transaction_id'],
      'amount': uri.queryParameters['amount'],
      'currency': uri.queryParameters['currency'],
    };
  }

  Future<PaymentResponse> startAvatarPurchase({
    required String avatarId,
    String? returnUrl,
  }) async {
    final alreadyOwns = await doesUserOwnAvatar(avatarId);
    if (alreadyOwns) {
      throw Exception('You Already Own This Avatar');
    }

    final paymentResponse = await createAvatarPaymentLink(
      avatarId: avatarId,
      returnUrl: returnUrl,
    );

    await launchPaymentFlow(paymentResponse.paymentLink);

    return paymentResponse;
  }

  Future<PaymentStatusResponse> waitForPaymentCompletion(
    String transactionId, {
    int maxAttempts = 30,
    Duration pollInterval = const Duration(seconds: 2),
  }) async {
    for (int attempt = 0; attempt < maxAttempts; attempt++) {
      final status = await checkPaymentStatus(transactionId);

      if (status.isSucceeded || status.isFailed || status.isCancelled) {
        return status;
      }

      await Future.delayed(pollInterval);
    }

    throw Exception('Payment Status Check Timeout');
  }
}
