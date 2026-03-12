import 'package:get_storage/get_storage.dart';
import '../core/api_client.dart';
import '../models/user_model.dart';

class AuthService {
  final ApiClient _apiClient = ApiClient();
  final box = GetStorage();

  // Register
  Future<UserModel> register({
    required String fullName,
    required String email,
    required String password,
  }) async {
    try {
      final response = await _apiClient.client.post(
        "/auth/register",
        data: {
          "fullName": fullName,
          "email": email,
          "password": password,
        },
      );

      // Check if response is successful
      if (response.statusCode == 200 || response.statusCode == 201) {
        final userData = response.data["user"];
        final token = response.data["token"];

        if (token != null) {
          await box.write("token", token);
        }

        return UserModel.fromJson({
          ...userData,
          "token": token,
        });
      } else {
        throw Exception('Registration failed: ${response.statusCode}');
      }
    } catch (e) {
      // Re-throw with a more specific message
      throw Exception('Registration error: ${e.toString()}');
    }
  }

  // Login
  Future<UserModel> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _apiClient.client.post(
        "/auth/login",
        data: {
          "email": email,
          "password": password,
        },
      );

      // Check if response is successful
      if (response.statusCode == 200 || response.statusCode == 201) {
        final userData = response.data["user"];
        final token = response.data["token"];

        if (token != null) {
          await box.write("token", token);
        }

        return UserModel.fromJson({
          ...userData,
          "token": token,
        });
      } else {
        throw Exception('Login failed: ${response.statusCode}');
      }
    } catch (e) {
      // Re-throw with a more specific message
      throw Exception('Login error: ${e.toString()}');
    }
  }

  void logout() {
    box.remove("token");
  }
}