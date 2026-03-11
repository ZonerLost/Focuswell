import 'dart:convert';
import 'package:focus_well/view/screens/bottom_nav_bar/bottom_nav_bar.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import '../service/auth_api_verification.dart'; // Fixed import name

class AuthController extends GetxController {
  RxBool isLoading = false.obs;

  Future<void> verifyEmailOtp({
    required String emailVerificationOtp,
    required String tokens,
  }) async {
    try {
      isLoading.value = true;

      final response = await AuthApiService.verifyEmailOtp(
        emailVerificationOtp: emailVerificationOtp,
        tokens: tokens,
      );

      final data = jsonDecode(response.body);

      if (response.statusCode == 200) {
        Get.snackbar(
          "Success",
          data["message"] ?? "Email verified successfully",
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );
        Get.offAll(
          () => BottomNavBar(),
        ); // Use widget instead of named route if not defined
      } else {
        Get.snackbar(
          "Error",
          data["message"] ?? "OTP verification failed",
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

  // New resend method
  Future<void> resendVerification(String email, String token) async {
    try {
      final response = await AuthApiService.resendVerificationEmail(
        email: email,
        token: token,
      );

      final data = jsonDecode(response.body);

      if (response.statusCode == 200) {
        Get.snackbar(
          "Success",
          data["message"] ?? "Verification email sent again",
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );
      } else {
        Get.snackbar(
          "Error",
          data["message"] ?? "Failed to resend email",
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
    }
  }
}
