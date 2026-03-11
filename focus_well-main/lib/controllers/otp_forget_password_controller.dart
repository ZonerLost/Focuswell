import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../service/forget_password_service.dart';
import '../view/screens/auth/forgot_password/reset_password.dart';

class VerifyForgotOtpController extends GetxController {
  RxBool isLoading = false.obs;

  Future<void> verifyOtp(String email, String otp) async {
    try {
      isLoading.value = true;

      final response = await ForgotPasswordApi.verifyOtp(
        email: email,
        otp: otp,
      );

      final data = jsonDecode(response.body);

      print("VERIFY OTP RESPONSE: $data");

      if (response.statusCode == 200) {
        Get.snackbar(
          "Success",
          data["message"] ?? "OTP verified",
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );

        Get.to(() => ResetPassword(email: email, token: data["tokens"]["access"]["token"]?? ""));
      } else {
        Get.snackbar(
          "Error",
          data["message"] ?? "Invalid OTP",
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
  Future<void> resendOtp(String email) async {
  try {

    final response = await ForgotPasswordApi.sendOtp(email);

    final data = jsonDecode(response.body);

    if (response.statusCode == 200) {

      Get.snackbar(
        "Success",
        data["message"] ?? "OTP sent again",
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );

    } else {

      Get.snackbar(
        "Error",
        data["message"] ?? "Failed to resend OTP",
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
