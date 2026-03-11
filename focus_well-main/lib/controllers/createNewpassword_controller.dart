import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../service/forget_password_service.dart';
import '../view/screens/auth/login/login.dart';

class ResetPasswordController extends GetxController {

  RxBool isLoading = false.obs;

  Future<void> resetPassword({
    required String token,
    required String newPassword,
    required String confirmPassword,
  }) async {

    try {

      isLoading.value = true;

      final response = await ForgotPasswordApi.resetPassword(
        token: token,
        newPassword: newPassword,
        confirmPassword: confirmPassword,
      );

      final data = jsonDecode(response.body);

      if (response.statusCode == 200) {

        Get.snackbar(
          "Success",
          data["message"] ?? "Password updated successfully",
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );

        Get.offAll(() => Login());

      } else {

        Get.snackbar(
          "Error",
          data["message"] ?? "Password reset failed",
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );

      }

    } catch (e) {

      Get.snackbar(
        "Error",
        e.toString(),
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );

    } finally {

      isLoading.value = false;

    }
  }
}