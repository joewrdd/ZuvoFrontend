abstract class IAuthRepository {
  Future<Map<String, dynamic>> signup({
    required String email,
    required String username,
    required String password,
    required String confirmPassword,
    required String firstName,
    required String lastName,
  });

  Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  });

  Future<Map<String, dynamic>> getCurrentUser();

  Future<Map<String, dynamic>> logout();

  Future<Map<String, dynamic>> updateProfile({
    String? username,
    String? firstName,
    String? lastName,
    String? bio,
    String? profilePictureUrl,
    bool? privateAccount,
  });

  Future<Map<String, dynamic>> getPublicProfile(String username);

  Future<Map<String, dynamic>> deleteAccount();
}