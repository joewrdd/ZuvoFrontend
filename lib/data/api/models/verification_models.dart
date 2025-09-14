// Request models for OTP verification endpoints

class SendVerificationCodeRequest {
  final String email;

  SendVerificationCodeRequest({
    required this.email,
  });

  Map<String, dynamic> toJson() => {
    'email': email,
  };
}

class VerifyEmailCodeRequest {
  final String email;
  final String code;

  VerifyEmailCodeRequest({
    required this.email,
    required this.code,
  });

  Map<String, dynamic> toJson() => {
    'email': email,
    'code': code,
  };
}

class CheckUsernameRequest {
  final String username;

  CheckUsernameRequest({
    required this.username,
  });

  Map<String, dynamic> toJson() => {
    'username': username,
  };
}

// Response models for OTP verification endpoints

class SendVerificationCodeResponse {
  final String message;
  final int expiresInMinutes;

  SendVerificationCodeResponse({
    required this.message,
    required this.expiresInMinutes,
  });

  factory SendVerificationCodeResponse.fromJson(Map<String, dynamic> json) {
    return SendVerificationCodeResponse(
      message: json['message'] as String,
      expiresInMinutes: json['expires_in_minutes'] as int,
    );
  }
}

class VerifyEmailCodeResponse {
  final String message;
  final bool verified;

  VerifyEmailCodeResponse({
    required this.message,
    required this.verified,
  });

  factory VerifyEmailCodeResponse.fromJson(Map<String, dynamic> json) {
    return VerifyEmailCodeResponse(
      message: json['message'] as String,
      verified: json['verified'] as bool,
    );
  }
}

class CheckUsernameResponse {
  final bool available;
  final String message;

  CheckUsernameResponse({
    required this.available,
    required this.message,
  });

  factory CheckUsernameResponse.fromJson(Map<String, dynamic> json) {
    return CheckUsernameResponse(
      available: json['available'] as bool,
      message: json['message'] as String,
    );
  }
}