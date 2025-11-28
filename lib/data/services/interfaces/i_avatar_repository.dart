import '../../../ui/main/views/avatar/models/avatar_model.dart';
import '../../../ui/main/views/avatar/models/payment_model.dart';

abstract class IAvatarRepository {
  Future<List<AvatarModel>> getAllAvatars({
    int skip = 0,
    int limit = 100,
    String? avatarType,
    bool availableOnly = false,
  });

  Future<AvatarModel> getAvatarById(String id);

  Future<List<UserAvatarModel>> getMyAvatars();

  Future<void> activateAvatar(String avatarId);

  Future<List<String>> getAvatarTypes();

  Future<List<AvatarModel>> getAvatarsByType(String type);

  Future<List<AvatarModel>> getAvailableAvatars();

  //======== Payment Methods =========
  Future<PaymentResponse> createPaymentLink(PaymentRequest request);

  Future<PaymentStatusResponse> getPaymentStatus(String transactionId);

  Future<PaymentStatusResponse> verifyPayment(String transactionId);

  Future<List<PaymentStatusResponse>> getMyPayments();

  Future<AvatarOwnershipResponse> checkAvatarOwnership(String avatarId);
}
