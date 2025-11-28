import '../../../ui/main/views/avatar/models/payment_model.dart';

abstract class IPaymentService {
  Future<PaymentResponse> createAvatarPaymentLink({
    required String avatarId,
    String? returnUrl,
  });

  Future<PaymentStatusResponse> checkPaymentStatus(String transactionId);

  Future<PaymentStatusResponse> verifyPayment(String transactionId);

  Future<List<PaymentStatusResponse>> getPaymentHistory();

  Future<bool> doesUserOwnAvatar(String avatarId);

  Future<void> launchPaymentFlow(String paymentLink);

  Future<void> handlePaymentCallback(String callbackUrl);

  bool isPaymentSuccessful(String callbackUrl);

  Map<String, String?> extractPaymentInfo(String callbackUrl);
}
