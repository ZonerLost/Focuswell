import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../service/forget_password_service.dart';
import '../view/screens/auth/forgot_password/otp_verification.dart';

class ForgotPasswordController extends GetxController {

  RxBool isLoading = false.obs;

  Future<void> sendOtp(String email) async {

    try {
      isLoading.value = true;

      final response = await ForgotPasswordApi.sendOtp(email);

      final data = jsonDecode(response.body);
      print("Response from sendOtp: $data");

      if (response.statusCode == 200) {

        Get.snackbar(
          "Success",
          data["message"] ?? "OTP sent successfully",
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );

        Get.to(() => OTPVerification(email: email));

      } else {

        Get.snackbar(
          "Error",
          data["message"] ?? "Failed to send OTP",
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