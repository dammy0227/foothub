import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/user_model.dart';
import '../services/user_service.dart';
import 'auth_controller.dart'; // Add this import

class UserController extends GetxController {
  final UserService _userService = UserService();
  Rxn<UserModel> profile = Rxn<UserModel>();
  RxList<UserModel> allUsers = <UserModel>[].obs;
  RxBool isLoading = false.obs;

  Future<void> getProfile() async {
    try {
      isLoading.value = true;
      profile.value = await _userService.getProfile();

      final authController = Get.find<AuthController>();
      authController.currentUser.value = profile.value;
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> updateProfile(Map<String, dynamic> data) async {
    try {
      isLoading.value = true;
      final updatedUser = await _userService.updateProfile(data);
      profile.value = updatedUser;

      final authController = Get.find<AuthController>();
      authController.currentUser.value = updatedUser;

      Get.snackbar(
        "Success",
        "Profile updated successfully",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
    } catch (e) {
      Get.snackbar(
        "Error",
        "Failed to update profile",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchAllUsers() async {
    try {
      isLoading.value = true;
      allUsers.value = await _userService.getAllUsers();
    } finally {
      isLoading.value = false;
    }
  }
}
