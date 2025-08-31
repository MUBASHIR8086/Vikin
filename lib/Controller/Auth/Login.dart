import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vikn_codes/Model/Auth/Authmodel.dart';
import 'package:vikn_codes/service/Auth/Auth.dart';

class LoginProvider with ChangeNotifier {
  final AuthService _authService = AuthService();

  bool _isLoading = false;
  String? _errorMessage;
  bool _isAuthenticated = false;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get isAuthenticated => _isAuthenticated;

  Future<bool> login(String username, String password) async {
    print("\n=== LOGIN PROVIDER START ===");

    if (username.isEmpty || password.isEmpty) {
      _errorMessage = "Please enter both username and password";
      notifyListeners();
      return false;
    }

    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      LoginResponse response = await _authService.login(username, password);

      print("\nLoginProvider Response Check:");
      print("- Success flag: ${response.success}");
      print("- Access Token exists: ${response.token.isNotEmpty}");
      print("- Access Token length: ${response.token.length}");
      print("- Refresh Token exists: ${response.refreshToken.isNotEmpty}");
      print("- User ID: ${response.userId}");
      print("- Message: ${response.message}");

      if (response.success && response.token.isNotEmpty) {
        // Save tokens and user data
        final prefs = await SharedPreferences.getInstance();

        // Save the tokens
        bool accessSaved = await prefs.setString(
          "access_token",
          response.token,
        );
        bool refreshSaved = await prefs.setString(
          "refresh_token",
          response.refreshToken,
        );
        bool userIdSaved = await prefs.setString(
          "userId",
          response.userId.toString(),
        );

        print("\n=== TOKEN SAVE STATUS ===");
        print("Access token saved: $accessSaved");
        print("Refresh token saved: $refreshSaved");
        print("User ID saved: $userIdSaved");

        // Verify tokens were saved
        String? savedToken = prefs.getString("access_token");
        print(
          "Verification - Saved token exists: ${savedToken != null && savedToken.isNotEmpty}",
        );

        // Save additional user info if available
        if (response.username != null) {
          await prefs.setString("username", response.username!);
        }
        if (response.email != null) {
          await prefs.setString("email", response.email!);
        }
        if (response.role != null) {
          await prefs.setString("role", response.role!);
        }

        _isAuthenticated = true;
        _isLoading = false;
        notifyListeners();
        return true;
      } else {
        print("ERROR: Login success but no token!");
        print("Token: '${response.token}'");
        print("Success: ${response.success}");

        _isLoading = false;
        _errorMessage = "Login successful but no authentication token received";
        notifyListeners();
        return false;
      }
    } catch (e) {
      print("LoginProvider Error: $e");
      print("Stack trace: ${StackTrace.current}");
      _isLoading = false;
      _errorMessage = e.toString().replaceAll('Exception: ', '');
      notifyListeners();
      return false;
    }
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove("token");
    await prefs.remove("userId");
    _isAuthenticated = false;
    notifyListeners();
  }

  Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString("token");
  }

  Future<bool> checkAuthStatus() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      String? token = prefs.getString("token");
      _isAuthenticated = token != null && token.isNotEmpty;
      notifyListeners();
      return _isAuthenticated;
    } catch (e) {
      return false;
    }
  }
}
