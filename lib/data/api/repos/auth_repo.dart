import 'package:dio/dio.dart';
import '../exceptions.dart';
import '../../services/interfaces/i_auth_repository.dart';
import '../../services/interfaces/i_api_client.dart';
import '../models/verification_models.dart';

class AuthRepository implements IAuthRepository {
  final IApiClient _apiClient;

  AuthRepository(this._apiClient);

  // POST /auth/signup
  @override
  Future<Map<String, dynamic>> signup({
    required String email,
    required String username,
    required String password,
    required String confirmPassword,
    required String firstName,
    required String lastName,
  }) async {
    try {
      final response = await _apiClient.post(
        'auth/signup',
        data: {
          'email': email,
          'username': username,
          'password': password,
          'confirm_password': confirmPassword,
          'first_name': firstName,
          'last_name': lastName,
        },
      );
      return response;
    } catch (e) {
      throw _handleError(e);
    }
  }

  // POST /auth/login
  @override
  Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _apiClient.post(
        'auth/login',
        data: {
          'username':
              email, // FastAPI OAuth2PasswordRequestForm uses 'username' field
          'password': password,
        },
        options: Options(
          headers: {'Content-Type': 'application/x-www-form-urlencoded'},
        ),
      );
      return response;
    } catch (e) {
      throw _handleError(e);
    }
  }

  // GET /auth/me
  @override
  Future<Map<String, dynamic>> getCurrentUser() async {
    try {
      final response = await _apiClient.get('auth/me');
      return response;
    } catch (e) {
      throw _handleError(e);
    }
  }

  // POST /auth/logout
  @override
  Future<Map<String, dynamic>> logout() async {
    try {
      final response = await _apiClient.post('auth/logout');
      return response;
    } catch (e) {
      throw _handleError(e);
    }
  }

  // PUT /auth/update-profile
  @override
  Future<Map<String, dynamic>> updateProfile({
    String? username,
    String? firstName,
    String? lastName,
    String? bio,
    String? profilePictureUrl,
    bool? privateAccount,
    String? website,
    String? location,
    DateTime? dateOfBirth,
  }) async {
    try {
      final Map<String, dynamic> data = {};

      if (username != null) data['username'] = username;
      if (firstName != null) data['first_name'] = firstName;
      if (lastName != null) data['last_name'] = lastName;
      if (bio != null) data['bio'] = bio;
      if (profilePictureUrl != null) {
        data['profile_picture_url'] = profilePictureUrl;
      }
      if (privateAccount != null) data['private_account'] = privateAccount;
      if (website != null) data['website'] = website;
      if (location != null) data['location'] = location;
      if (dateOfBirth != null) {
        data['date_of_birth'] = dateOfBirth.toIso8601String();
      }

      final response = await _apiClient.put('auth/update-profile', data: data);
      return response;
    } catch (e) {
      throw _handleError(e);
    }
  }

  // GET /auth/profile/{username}
  @override
  Future<Map<String, dynamic>> getPublicProfile(String username) async {
    try {
      final response = await _apiClient.get('auth/profile/$username');
      return response;
    } catch (e) {
      throw _handleError(e);
    }
  }

  // DELETE /auth/delete-account
  @override
  Future<Map<String, dynamic>> deleteAccount() async {
    try {
      final response = await _apiClient.delete('auth/delete-account');
      return response;
    } catch (e) {
      throw _handleError(e);
    }
  }

  // POST /auth/send-verification-code
  @override
  Future<Map<String, dynamic>> sendVerificationCode({
    required String email,
  }) async {
    try {
      final request = SendVerificationCodeRequest(email: email);
      final response = await _apiClient.post(
        'auth/send-verification-code',
        data: request.toJson(),
      );
      return response;
    } catch (e) {
      throw _handleError(e);
    }
  }

  // POST /auth/verify-email-code
  @override
  Future<Map<String, dynamic>> verifyEmailCode({
    required String email,
    required String code,
  }) async {
    try {
      final request = VerifyEmailCodeRequest(email: email, code: code);
      final response = await _apiClient.post(
        'auth/verify-email-code',
        data: request.toJson(),
      );
      return response;
    } catch (e) {
      throw _handleError(e);
    }
  }

  // POST /auth/check-username
  @override
  Future<Map<String, dynamic>> checkUsername({required String username}) async {
    try {
      final request = CheckUsernameRequest(username: username);
      final response = await _apiClient.post(
        'auth/check-username',
        data: request.toJson(),
      );
      return response;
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
