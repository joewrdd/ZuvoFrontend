import 'package:dio/dio.dart';
import '../api_client.dart';
import '../exceptions.dart';

class AuthRepository {
  final ApiClient _apiClient = ApiClient();

  // POST /auth/signup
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
  Future<Map<String, dynamic>> getCurrentUser() async {
    try {
      final response = await _apiClient.get('auth/me');
      return response;
    } catch (e) {
      throw _handleError(e);
    }
  }

  // POST /auth/logout
  Future<Map<String, dynamic>> logout() async {
    try {
      final response = await _apiClient.post('auth/logout');
      return response;
    } catch (e) {
      throw _handleError(e);
    }
  }

  // PUT /auth/update-profile
  Future<Map<String, dynamic>> updateProfile({
    String? username,
    String? firstName,
    String? lastName,
    String? bio,
    String? profilePictureUrl,
    bool? privateAccount,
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

      final response = await _apiClient.put('auth/update-profile', data: data);
      return response;
    } catch (e) {
      throw _handleError(e);
    }
  }

  // GET /auth/profile/{username}
  Future<Map<String, dynamic>> getPublicProfile(String username) async {
    try {
      final response = await _apiClient.get('auth/profile/$username');
      return response;
    } catch (e) {
      throw _handleError(e);
    }
  }

  // DELETE /auth/delete-account
  Future<Map<String, dynamic>> deleteAccount() async {
    try {
      final response = await _apiClient.delete('auth/delete-account');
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
