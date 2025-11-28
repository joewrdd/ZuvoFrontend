import '../../../ui/main/views/avatar/models/avatar_model.dart';
import '../../../ui/main/views/avatar/models/payment_model.dart';
import '../../services/interfaces/i_avatar_repository.dart';
import '../../services/interfaces/i_api_client.dart';
import '../exceptions.dart';

class AvatarRepository implements IAvatarRepository {
  final IApiClient _apiClient;

  AvatarRepository(this._apiClient);

  // GET /avatars
  @override
  Future<List<AvatarModel>> getAllAvatars({
    int skip = 0,
    int limit = 100,
    String? avatarType,
    bool availableOnly = false,
  }) async {
    final queryParams = <String, dynamic>{'skip': skip, 'limit': limit};

    if (avatarType != null) {
      queryParams['avatar_type'] = avatarType;
    }

    if (availableOnly) {
      queryParams['available_only'] = true;
    }

    final response = await _apiClient.get(
      '/avatars',
      queryParameters: queryParams,
    );

    return (response as List)
        .map((json) => AvatarModel.fromJson(json))
        .toList();
  }

  // GET /avatars/{id}
  @override
  Future<AvatarModel> getAvatarById(String id) async {
    final response = await _apiClient.get('/avatars/$id');
    return AvatarModel.fromJson(response);
  }

  // GET /avatars/user/my-avatars
  @override
  Future<List<UserAvatarModel>> getMyAvatars() async {
    final response = await _apiClient.get('/avatars/user/my-avatars');
    return (response as List)
        .map((json) => UserAvatarModel.fromJson(json))
        .toList();
  }

  // GET /avatars/check-ownership/{avatar_id}
  @override
  Future<AvatarOwnershipResponse> checkAvatarOwnership(String avatarId) async {
    try {
      final response = await _apiClient.get('/avatars/check-ownership/$avatarId');
      return AvatarOwnershipResponse.fromJson(response);
    } catch (e) {
      throw _handleError(e);
    }
  }

  // PUT /avatars/activate/{avatar_id}
  @override
  Future<void> activateAvatar(String avatarId) async {
    await _apiClient.put('/avatars/activate/$avatarId');
  }

  // GET /avatars/types/
  @override
  Future<List<String>> getAvatarTypes() async {
    final response = await _apiClient.get('/avatars/types/');
    return (response as List).cast<String>();
  }

  // GET /avatars/types/{type}
  @override
  Future<List<AvatarModel>> getAvatarsByType(String type) async {
    return getAllAvatars(avatarType: type);
  }

  // GET /avatars/available
  @override
  Future<List<AvatarModel>> getAvailableAvatars() async {
    return getAllAvatars(availableOnly: true);
  }

  // POST /payments/create-payment-link
  @override
  Future<PaymentResponse> createPaymentLink(PaymentRequest request) async {
    try {
      final response = await _apiClient.post(
        '/payments/create-payment-link',
        data: request.toJson(),
      );
      return PaymentResponse.fromJson(response);
    } catch (e) {
      throw _handleError(e);
    }
  }

  // GET /payments/status/{transaction_id}
  @override
  Future<PaymentStatusResponse> getPaymentStatus(String transactionId) async {
    try {
      final response = await _apiClient.get('/payments/status/$transactionId');
      return PaymentStatusResponse.fromJson(response);
    } catch (e) {
      throw _handleError(e);
    }
  }

  // POST /payments/verify/{transaction_id} - Checks with Dodo API directly
  @override
  Future<PaymentStatusResponse> verifyPayment(String transactionId) async {
    try {
      final response = await _apiClient.post('/payments/verify/$transactionId');
      return PaymentStatusResponse.fromJson(response);
    } catch (e) {
      throw _handleError(e);
    }
  }

  // GET /payments/my-payments
  @override
  Future<List<PaymentStatusResponse>> getMyPayments() async {
    try {
      final response = await _apiClient.get('/payments/my-payments');
      return (response as List)
          .map((json) => PaymentStatusResponse.fromJson(json))
          .toList();
    } catch (e) {
      throw _handleError(e);
    }
  }

  Exception _handleError(dynamic error) {
    if (error is AppException) {
      return error;
    }
    return FetchDataException('An unexpected error occurred: $error');
  }
}
