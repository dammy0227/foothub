import '../core/api_client.dart';
import '../models/user_model.dart';

class UserService {
  final ApiClient _apiClient = ApiClient();

  Future<UserModel> getProfile() async {
    final response =
    await _apiClient.client.get("/users/profile");

    return UserModel.fromJson(response.data);
  }

  Future<UserModel> updateProfile(
      Map<String, dynamic> data) async {
    final response =
    await _apiClient.client.put(
      "/users/profile",
      data: data,
    );

    return UserModel.fromJson(response.data);
  }

  Future<List<UserModel>> getAllUsers() async {
    final response =
    await _apiClient.client.get("/users");

    return List<UserModel>.from(
      response.data.map((user) =>
          UserModel.fromJson(user)),
    );
  }
}