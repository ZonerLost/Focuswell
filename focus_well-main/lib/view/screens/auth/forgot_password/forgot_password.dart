import 'package:focus_well/controllers/forget_password_controller.dart';
import 'package:focus_well/view/screens/auth/forgot_password/otp_verification.dart';
import 'package:focus_well/view/widget/custom_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:focus_well/constants/app_colors.dart';
import 'package:focus_well/constants/app_images.dart';
import 'package:focus_well/constants/app_sizes.dart';
import 'package:focus_well/view/screens/auth/forgot_password/reset_password.dart';
import 'package:focus_well/view/widget/custom_dialog_widget.dart';
import 'package:focus_well/view/widget/heading_widget.dart';
import 'package:focus_well/view/widget/my_button_widget.dart';
import 'package:focus_well/view/widget/my_text_field_widget.dart';
import 'package:focus_well/view/widget/my_text_widget.dart';
import 'package:get/get.dart';

class ForgotPassword extends StatefulWidget {
  @override
  State<ForgotPassword> createState() => _ForgotPasswordState();
}

class _ForgotPasswordState extends State<ForgotPassword> {
  late TextEditingController _emailController;
  // late TextEditingController _passwordController;
  final ForgotPasswordController controller = Get.put(
    ForgotPasswordController(),
  );
  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController();
    // _passwordController = TextEditingController();
  }

  @override
  void dispose() {
    _emailController.dispose();
    // _passwordController.dispose();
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
        appBar: simpleAppBar(bgColor: Colors.transparent),
        body: ListView(
          shrinkWrap: true,
          padding: AppSizes.DEFAULT,
          physics: BouncingScrollPhysics(),
          children: [
            AuthHeading(
              title: 'Forgot Password',
              subTitle:
                  "Please enter your email address.\nWe'll send you a link to reset your password.",
            ),
            MyTextField(
              controller: _emailController,
              labelText: 'Email Address',
              hintText: 'example@gmail.com',
            ),
          ],
        ),
        bottomNavigationBar: Padding(
          padding: AppSizes.DEFAULT,
          child: MyButton(
            buttonText: 'Send',
            onTap: () {
              if (_emailController.text.isEmpty) {
                Get.snackbar(
                  "Error",
                  "Please enter email",
                  backgroundColor: Colors.red,
                  colorText: Colors.white,
                );

                return;
              }

              controller.sendOtp(_emailController.text.trim());
            },
          ),
        ),
      ),
    );
  }
}
