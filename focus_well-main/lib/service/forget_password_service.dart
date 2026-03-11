import 'dart:convert';
import 'package:http/http.dart' as http;

class ForgotPasswordApi {

  static const String baseUrl = "http://localhost:4000/v1/auth";

  static Future<http.Response> sendOtp(String email) async {

    final url = Uri.parse("$baseUrl/forgotpasswordwithotp");

    final response = await http.post(
      url,
      headers: {
        "Content-Type": "application/json",
      },
      body: jsonEncode({
        "email": email,
      }),
    );

    return response;
  }

  static Future<http.Response> verifyOtp({
    required String email,
    required String otp,
  }) async {

    final url = Uri.parse("$baseUrl/verify-email-forget-password-otp");

    final response = await http.post(
      url,
      headers: {
        "Content-Type": "application/json",
      },
      body: jsonEncode({
        "email": email,
        "passwordResetOtp": otp,
      }),
    );

    return response;
  }

  static Future<http.Response> resetPassword({
    required String token,
    required String newPassword,
    required String confirmPassword,
  }) async {

    final url = Uri.parse("$baseUrl/createnew-passwords");

    final response = await http.post(
      url,
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token",
      },
      body: jsonEncode({
        "newPassword": newPassword,
        "confirmPassword": confirmPassword,
      }),
    );

    return response;
  }

}