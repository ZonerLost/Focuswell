import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_web_auth_2/flutter_web_auth_2.dart';

class AuthService {
  static const String baseUrl = "http://localhost:4000/v1/auth";

  static Future registerUser({
  required String name,
  required String email,
  required String password,
}) async {

  final response = await http.post(
    Uri.parse("$baseUrl/register"),
    headers: {"Content-Type": "application/json"},
    body: jsonEncode({
      "name": name,
      "email": email,
      "password": password
    }),
  );

  if (response.statusCode == 201 || response.statusCode == 200) {
    return jsonDecode(response.body);
  } else {
    throw Exception("Registration failed");
  }
}
static Future<Map<String, dynamic>> loginUser({
    required String email,
    required String password,
  }) async {

    final response = await http.post(
      Uri.parse("$baseUrl/login"),
      headers: {
        "Content-Type": "application/json",
      },
      body: jsonEncode({
        "email": email,
        "password": password
      }),
    );

    final data = jsonDecode(response.body);

    if (response.statusCode == 200) {
      return data;
    } else {
      throw Exception(data["message"] ?? "Login failed");
    }
  }

// static Future<Map<String, dynamic>> SendVerificationEmail() async { 
//    final response = await http.post(
//     Uri.parse("https://yourapi.com/v1/auth/send-verification-email"),
//     headers: {
//       "Content-Type": "application/json"
//     },
//     body: jsonEncode({
//       "email": emailController.text
//     }),
//   );

//   if (response.statusCode == 200) {

//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (context) => OtpScreen(email: emailController.text),
//       ),
//     );

//   } else {
//     print("OTP sending failed");
//   }
// }
static Future<http.Response> verifyEmailOtp({
    required String email,
    required String otp,
    required String token,
  }) async {

    final response = await http.post(
      Uri.parse("$baseUrl/verify-email-otp"),
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token"
      },
      body: jsonEncode({
        "email": email,
        "emailVerificationOtp": otp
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