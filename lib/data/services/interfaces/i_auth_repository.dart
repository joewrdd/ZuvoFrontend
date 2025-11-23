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
    String? website,
    String? location,
    DateTime? dateOfBirth,
  });

  Future<Map<String, dynamic>> getPublicProfile(String username);

  Future<Map<String, dynamic>> deleteAccount();

  // OTP Verification Methods
  Future<Map<String, dynamic>> sendVerificationCode({required String email});

  Future<Map<String, dynamic>> verifyEmailCode({
    required String email,
    required String code,
  });

  Future<Map<String, dynamic>> checkUsername({required String username});
}
