import 'package:focus_well/view/screens/auth/forgot_password/reset_password.dart';
import 'package:focus_well/view/screens/bottom_nav_bar/bottom_nav_bar.dart';
import 'package:focus_well/view/widget/custom_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:focus_well/constants/app_images.dart';
import 'package:focus_well/view/widget/heading_widget.dart';
import 'package:get/get.dart';
import 'package:pinput/pinput.dart';
import 'package:focus_well/constants/app_colors.dart';
import 'package:focus_well/constants/app_sizes.dart';
import 'package:focus_well/view/widget/my_button_widget.dart';
import 'package:focus_well/view/widget/my_text_widget.dart';

class EmailVerification extends StatelessWidget {
  const EmailVerification({super.key});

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
                  'Enter verification code that you received at hel***@gmail.com',
            ),
            Pinput(
              length: 5,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              defaultPinTheme: defaultPinTheme,
              focusedPinTheme: defaultPinTheme.copyWith(
                decoration: defaultPinTheme.decoration!.copyWith(
                  color: kSecondaryColor.withValues(alpha: 0.1),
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
                  color: kSecondaryColor.withValues(alpha: 0.1),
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
              onCompleted: (pin) => print(pin),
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
                MyText(
                  text: "Resend",
                  size: 16,
                  weight: FontWeight.w500,
                  color: kSecondaryColor,
                ),
              ],
            ),
            SizedBox(height: 20),
            MyButton(
              buttonText: 'Continue',
              onTap: () {
                Get.to(() => BottomNavBar());
              },
            ),
          ],
        ),
      ),
    );
  }
}
