import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pinput/pinput.dart';

import 'package:focus_well/constants/app_colors.dart';
import 'package:focus_well/constants/app_images.dart';
import 'package:focus_well/constants/app_sizes.dart';
import 'package:focus_well/controllers/auth_controller.dart';
import 'package:focus_well/view/screens/auth/forgot_password/reset_password.dart'; // If needed; otherwise remove
import 'package:focus_well/view/screens/bottom_nav_bar/bottom_nav_bar.dart';
import 'package:focus_well/view/widget/custom_app_bar.dart';
import 'package:focus_well/view/widget/heading_widget.dart';
import 'package:focus_well/view/widget/my_button_widget.dart';
import 'package:focus_well/view/widget/my_text_widget.dart';

class EmailVerification extends StatefulWidget {
  final String email;
  final String tokens;

  const EmailVerification({
    super.key,
    required this.email,
    required this.tokens,
  });

  @override
  State<EmailVerification> createState() => _EmailVerificationState();
}

class _EmailVerificationState extends State<EmailVerification> {
  final AuthController authController = Get.put(AuthController());

  String emailVerificationOtp = "";

  // Dynamic email masking (e.g., h***@gmail.com)
  String get maskedEmail {
    final parts = widget.email.split('@');
    if (parts.length != 2) return widget.email;
    final local = parts[0];
    return '${local[0]}***@${parts[1]}';
  }

  @override
  Widget build(BuildContext context) {
    final defaultPinTheme = PinTheme(
      width: 54,
      height: 60,
      textStyle: TextStyle(
        fontSize: 30,
        color: kTertiaryColor,
        fontWeight: FontWeight.w500,
      ),
      decoration: BoxDecoration(
        color: kFillColor,
        borderRadius: BorderRadius.circular(12),
        border: Border(bottom: BorderSide(color: kBorderColor, width: 1.0)),
      ),
    );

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
              title: 'Email Verification',
              subTitle:
                  'Enter verification code that you received at $maskedEmail',
            ),
            Pinput(
              length: 5,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              defaultPinTheme: defaultPinTheme,
              focusedPinTheme: defaultPinTheme.copyWith(
                decoration: defaultPinTheme.decoration!.copyWith(
                  color: kSecondaryColor.withOpacity(0.1),
                  border: Border.all(color: kSecondaryColor),
                  borderRadius: BorderRadius.circular(12),
                ),
                textStyle: TextStyle(
                  fontSize: 30,
                  color: kSecondaryColor,
                  fontWeight: FontWeight.w500,
                ),
              ),
              submittedPinTheme: defaultPinTheme.copyWith(
                decoration: defaultPinTheme.decoration!.copyWith(
                  color: kSecondaryColor.withOpacity(0.1),
                  border: Border.all(color: kSecondaryColor),
                  borderRadius: BorderRadius.circular(12),
                ),
                textStyle: TextStyle(
                  fontSize: 30,
                  color: kSecondaryColor,
                  fontWeight: FontWeight.w500,
                ),
              ),
              pinputAutovalidateMode: PinputAutovalidateMode.onSubmit,
              showCursor: true,
              onCompleted: (pin) {
                setState(() {
                  emailVerificationOtp = pin;
                });
              },
            ),
            SizedBox(height: 50),
            Wrap(
              alignment: WrapAlignment.center,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                MyText(
                  text: "Didn't receive code? ",
                  size: 16,
                  color: kQuaternaryColor,
                ),
                GestureDetector(
                  onTap: () {
                    authController.resendVerification(widget.email, widget.tokens);
                  },
                  child: MyText(
                    text: "Resend",
                    size: 16,
                    weight: FontWeight.w500,
                    color: kSecondaryColor,
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            Obx(
              () => MyButton(
                buttonText: authController.isLoading.value
                    ? "Verifying..."
                    : "Continue",
                onTap: () {
                  if (emailVerificationOtp.length != 5) {
                    Get.snackbar('Error', 'Enter a complete 5-digit OTP', backgroundColor: Colors.red, colorText: Colors.white);
                    return;
                  }
                  authController.verifyEmailOtp(
                    emailVerificationOtp: emailVerificationOtp,
                    tokens: widget.tokens,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}