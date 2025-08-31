class LoginResponse {
  final bool success;
  final String token;
  final String refreshToken;
  final int userId;
  final String? message;
  final String? username;
  final String? email;
  final String? role;

  LoginResponse({
    required this.success,
    required this.token,
    required this.refreshToken,
    required this.userId,
    this.message,
    this.username,
    this.email,
    this.role,
  });

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    bool isSuccess = false;
    String accessToken = '';
    String refreshToken = '';
    int userId = 0;
    String? username;
    String? email;
    String? role;

    if (json['success'] == 6000) {
      isSuccess = true;
    }

    if (json['data'] != null && json['data'] is Map) {
      var data = json['data'];

      accessToken = data['access'] ?? '';
      refreshToken = data['refresh'] ?? '';

      userId = data['user_id'] ?? 0;
      username = data['username'];
      email = data['email'];
      role = data['role'];

      print("Extracted access token: ${accessToken.substring(0, 50)}...");
      print("Extracted refresh token: ${refreshToken.substring(0, 50)}...");
      print("Extracted user_id: $userId");
    }

    // Get message from root level
    String? message = json['message'];

    return LoginResponse(
      success: isSuccess,
      token: accessToken,
      refreshToken: refreshToken,
      userId: userId,
      message: message,
      username: username,
      email: email,
      role: role,
    );
  }
}
