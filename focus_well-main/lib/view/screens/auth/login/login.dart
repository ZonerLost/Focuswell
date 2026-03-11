import 'package:focus_well/view/screens/bottom_nav_bar/bottom_nav_bar.dart';
import 'package:focus_well/view/widget/custom_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:focus_well/constants/app_colors.dart';
import 'package:focus_well/constants/app_images.dart';
import 'package:focus_well/constants/app_sizes.dart';
import 'package:focus_well/view/screens/auth/forgot_password/forgot_password.dart';
import 'package:focus_well/view/screens/auth/register/register.dart';
import 'package:focus_well/view/widget/custom_check_box_widget.dart';
import 'package:focus_well/view/widget/heading_widget.dart';
import 'package:focus_well/view/widget/my_button_widget.dart';
import 'package:focus_well/view/widget/my_text_field_widget.dart';
import 'package:focus_well/view/widget/my_text_widget.dart';
import 'package:focus_well/service/auth_service.dart';
import 'package:get/get.dart';

class Login extends StatefulWidget {
  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  late TextEditingController _emailController;
  late TextEditingController _passwordController;

  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: Get.height,
      width: Get.width,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(Assets.imagesAuthBg),
          fit: BoxFit.cover,
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: simpleAppBar(bgColor: Colors.transparent, haveLeading: false),
        body: ListView(
          shrinkWrap: true,
          padding: AppSizes.DEFAULT,
          physics: BouncingScrollPhysics(),
          children: [
            AuthHeading(
              title: 'Sign in',
              subTitle: 'Please enter the credentials to get started.',
            ),
            MyTextField(
              controller: _emailController,
              labelText: 'Email Address',
              hintText: 'example@gmail.com',
            ),
            MyTextField(
              controller: _passwordController,
              marginBottom: 12,
              labelText: 'Password',
              hintText: '********',
              isObSecure: true,
              suffix: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [Image.asset(Assets.imagesVisibility, height: 24)],
              ),
            ),
            MyText(
              onTap: () {
                Get.to(() => ForgotPassword());
              },
              text: 'Forgot Password?',
              size: 14,
              color: kSecondaryColor,
              weight: FontWeight.w500,
              textAlign: TextAlign.end,
              paddingBottom: 60,
            ),
            Row(
              children: [
                CustomCheckBox(isActive: true, onTap: () {}),
                Expanded(
                  child: MyText(
                    text: 'Remember me',
                    size: 16,
                    paddingLeft: 8,
                    weight: FontWeight.w500,
                  ),
                ),
              ],
            ),
            SizedBox(height: 24),
            MyButton(
              buttonText: 'Login',
              onTap: () async {
                try {
                  final response = await AuthService.loginUser(
                    email: _emailController.text.trim(),
                    password: _passwordController.text.trim(),
                  );

                  if (response["user"] != null) {
                    Get.snackbar(
                      "Success",
                      "Login successful",
                      backgroundColor: Colors.green,
                      colorText: Colors.white,
                    );

                    Get.offAll(() => BottomNavBar());
                  }
                } catch (e) {
                  Get.snackbar(
                    "Error",
                    e.toString(),
                    backgroundColor: Colors.red,
                    colorText: Colors.white,
                  );
                }
              },
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 20),
              child: Row(
                children: [
                  Expanded(child: Container(height: 1, color: kBorderColor)),
                  MyText(
                    text: 'or continue with',
                    size: 14,
                    color: kQuaternaryColor,
                    paddingLeft: 7,
                    paddingRight: 7,
                  ),
                  Expanded(child: Container(height: 1, color: kBorderColor)),
                ],
              ),
            ),
            Row(
  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
  children: [

    /// GOOGLE LOGIN
    GestureDetector(
      onTap: () async {
        try {

          final result = await AuthService.loginWithGoogle();

          if (result != null) {

            final uri = Uri.parse(result);
            final token = uri.queryParameters['token'];

            if (token != null) {

              Get.snackbar(
                "Success",
                "Google login successful",
                backgroundColor: Colors.green,
                colorText: Colors.white,
              );

              Get.offAll(() => BottomNavBar());

            }

          }

        } catch (e) {

          Get.snackbar(
            "Error",
            e.toString(),
            backgroundColor: Colors.red,
            colorText: Colors.white,
          );

        }
      },
      child: Container(
        height: 48,
        width: 48,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: kTertiaryColor.withValues(alpha: .2),
              blurRadius: 4,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Image.asset(Assets.imagesGoogle),
      ),
    ),

    /// APPLE (placeholder)
    Container(
      height: 48,
      width: 48,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: kTertiaryColor.withValues(alpha: .2),
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Image.asset(Assets.imagesApple),
    ),

    /// FACEBOOK (placeholder)
    Container(
      height: 48,
      width: 48,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: kTertiaryColor.withValues(alpha: .2),
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Image.asset(Assets.imagesFacebook),
    ),

  ],
),
            SizedBox(height: 20),
            Wrap(
              alignment: WrapAlignment.center,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                MyText(
                  text: "Don’t have an Account? ",
                  size: 16,
                  color: kQuaternaryColor,
                ),
                MyText(
                  onTap: () {
                    Get.to(() => Register());
                  },
                  text: 'Register',
                  size: 16,
                  decoration: TextDecoration.underline,
                  color: kSecondaryColor,
                  weight: FontWeight.w500,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
