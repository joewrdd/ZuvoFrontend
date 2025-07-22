class AuthTokens {
  final String accessToken;
  final String tokenType;

  AuthTokens({required this.accessToken, required this.tokenType});

  factory AuthTokens.fromJson(Map<String, dynamic> json) {
    return AuthTokens(
      accessToken: json['access_token'],
      tokenType: json['token_type'],
    );
  }
}
