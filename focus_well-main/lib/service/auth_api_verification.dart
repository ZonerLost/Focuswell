import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_web_auth_2/flutter_web_auth_2.dart';

class AuthApiService {
  static const String baseUrl = "http://localhost:4000/v1/auth"; // Use env (e.g., from flutter_dotenv) for prod/dev

  static Future<http.Response> verifyEmailOtp({
  required String emailVerificationOtp,
  required String tokens,
}) async {

  final url = Uri.parse("$baseUrl/verify-email-otp");

  print("Request URL: $url");
  print("tokens: $tokens");
  print("OTP: $emailVerificationOtp");

  final response = await http.post(
    url,
    headers: {
      "Content-Type": "application/json",
      "Authorization": "Bearer $tokens",
    },
    body: jsonEncode({
      "emailVerificationOtp": emailVerificationOtp
    }),
  );

  print("Status Code: ${response.statusCode}");
  print("Response Body: ${response.body}");

  return response;
}

  // Add resend method
  static Future<http.Response> resendVerificationEmail({
  required String email,
  required String token,
}) async {

  final url = Uri.parse("$baseUrl/resend-verification-email");

  final response = await http.post(
    url,
    headers: {
      "Content-Type": "application/json",
      "Authorization": "Bearer $token",
    },
    body: jsonEncode({
      "email": email,
    }),
  );

  return response;
}

static Future<String?> loginWithGoogle() async {

    final result = await FlutterWebAuth2.authenticate(
      url: "http://localhost:4000/v1/auth/google",
      callbackUrlScheme: "focuswell",
    );

    return result;
  }
}