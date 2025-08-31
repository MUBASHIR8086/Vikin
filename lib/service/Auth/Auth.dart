import 'package:dio/dio.dart';
import 'package:vikn_codes/Model/Auth/Authmodel.dart';

class AuthService {
  final String baseUrl =
      "https://api.accounts.vikncodes.com/api/v1/users/login";
  late Dio _dio;

  AuthService() {
    _dio = Dio(
      BaseOptions(
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
        headers: {'Content-Type': 'application/json'},
        validateStatus: (status) {
          return status! < 500;
        },
      ),
    );
  }

  Future<LoginResponse> login(String username, String password) async {
    try {
      print("=== SENDING LOGIN REQUEST ===");
      print("URL: $baseUrl");
      print("Username: $username");

      final response = await _dio.post(
        baseUrl,
        data: {"username": username, "password": password, "is_mobile": true},
      );

      print("\n=== RESPONSE RECEIVED ===");
      print("Status Code: ${response.statusCode}");
      print("Response Type: ${response.data.runtimeType}");
      print("Full Response: ${response.data}");

      // Print detailed response structure
      if (response.data is Map) {
        print("\n=== RESPONSE DETAILS ===");
        (response.data as Map).forEach((key, value) {
          if (value is Map) {
            print("$key: {");
            value.forEach((k, v) {
              print("  $k: $v");
            });
            print("}");
          } else {
            print("$key: $value");
          }
        });
      }

      if (response.statusCode == 200 && response.data != null) {
        // Check if login was successful
        bool isLoginSuccess = false;
        String? message = response.data['message']?.toString();

        // Check various success indicators
        if (message != null && message.toLowerCase().contains('success')) {
          isLoginSuccess = true;
        }
        if (response.data['StatusCode'] == 6000) {
          isLoginSuccess = true;
        }
        if (response.data['status'] == 'success') {
          isLoginSuccess = true;
        }

        print("\n=== LOGIN SUCCESS CHECK ===");
        print("Is Login Success: $isLoginSuccess");
        print("Message: $message");

        if (isLoginSuccess) {
          return LoginResponse.fromJson(response.data);
        } else {
          throw Exception(message ?? 'Login failed');
        }
      } else {
        throw Exception('Login failed with status: ${response.statusCode}');
      }
    } on DioException catch (e) {
      print("\n=== DIO ERROR ===");
      if (e.response != null) {
        print("Error Status: ${e.response?.statusCode}");
        print("Error Data: ${e.response?.data}");
      } else {
        print("Error Type: ${e.type}");
        print("Error Message: ${e.message}");
      }
      throw Exception("Network error: ${e.message}");
    } catch (e) {
      print("\n=== UNEXPECTED ERROR ===");
      print("Error: $e");
      print("Stack Trace: ${StackTrace.current}");
      throw Exception("Error: $e");
    }
  }
}
