class AuthTokens {
  final String accessToken;
  final String? refreshToken;
  final String tokenType;

  AuthTokens({
    required this.accessToken,
    this.refreshToken,
    required this.tokenType,
  });

  factory AuthTokens.fromJson(Map<String, dynamic> json) {
    return AuthTokens(
      accessToken: json['access_token'] ?? '',
      refreshToken: json['refresh_token'],
      tokenType: json['token_type'] ?? 'bearer',
    );
  }
}
