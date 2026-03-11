import 'package:focus_well/view/widget/custom_app_bar.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:focus_well/constants/app_colors.dart';
import 'package:focus_well/constants/app_fonts.dart';
import 'package:focus_well/constants/app_images.dart';
import 'package:focus_well/constants/app_sizes.dart';
import 'package:focus_well/view/screens/auth/register/email_verification.dart';
import 'package:focus_well/view/widget/custom_check_box_widget.dart';
import 'package:focus_well/view/widget/heading_widget.dart';
import 'package:focus_well/view/widget/my_button_widget.dart';
import 'package:focus_well/view/widget/my_text_field_widget.dart';
import 'package:focus_well/view/widget/my_text_widget.dart';
import 'package:get/get.dart';
import 'package:focus_well/service/auth_service.dart';

class Register extends StatefulWidget {
  @override
  State<Register> createState() => _RegisterState();
}

class _RegisterState extends State<Register> {
  late TextEditingController _nameController;
  late TextEditingController _emailController;
  late TextEditingController _passwordController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController();
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
  }

  @override
  void dispose() {
    _nameController.dispose();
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
              title: 'Register Now',
              subTitle: 'Please enter the Information to get started.',
            ),
            MyTextField(
              controller: _nameController,
              labelText: 'Full name',
              hintText: 'Enter your full name',
            ),
            MyTextField(
              controller: _emailController,
              labelText: 'Email address',
              hintText: 'Enter your email',
            ),
            MyTextField(
              controller: _passwordController,
              marginBottom: 40,
              labelText: 'Create password',
              hintText: '********',
              isObSecure: true,
              suffix: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [Image.asset(Assets.imagesVisibility, height: 24)],
              ),
            ),

            Row(
              spacing: 8,
              children: [
                CustomCheckBox(isActive: false, onTap: () {}),
                Expanded(
                  child: RichText(
                    text: TextSpan(
                      style: TextStyle(
                        fontSize: 16,
                        fontFamily: AppFonts.Outfit,
                        color: kTertiaryColor,
                        fontWeight: FontWeight.w500,
                      ),
                      children: [
                        TextSpan(
                          text: 'I agree to the ',
                          style: TextStyle(
                            fontSize: 16,
                            color: kTertiaryColor,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        TextSpan(
                          text: 'Terms & Conditions',
                          style: TextStyle(
                            fontSize: 16,
                            color: kSecondaryColor,
                            fontWeight: FontWeight.w500,
                            decoration: TextDecoration.underline,
                          ),
                          recognizer: TapGestureRecognizer()
                            ..onTap = () {
                              // Handle Terms & Conditions tap
                            },
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 24),
            MyButton(
              buttonText: 'Continue',
              onTap: () async {
                final response = await AuthService.registerUser(
  name: _nameController.text,
  email: _emailController.text,
  password: _passwordController.text,
);

if (response["user"] != null) {

  Get.snackbar(
    "Success",
    "Account created successfully",
    backgroundColor: Colors.green,
    colorText: Colors.white,
  );

Get.to(() => EmailVerification(
  email: _emailController.text,
  tokens: '${response["tokens"]["access"]["token"]}',
));


} else {

  Get.snackbar(
    "Error",
    response["message"] ?? "Registration failed",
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
              children: List.generate(3, (index) {
                final images = [
                  Assets.imagesGoogle,
                  Assets.imagesApple,
                  Assets.imagesFacebook,
                ];
                return Container(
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
                  child: Image.asset(images[index], fit: BoxFit.cover),
                );
              }),
            ),

            SizedBox(height: 20),
            Wrap(
              alignment: WrapAlignment.center,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                MyText(
                  text: "Already have an Account? ",
                  size: 16,
                  color: kQuaternaryColor,
                ),
                MyText(
                  onTap: () {
                    Get.back();
                  },
                  text: 'Login',
                  size: 16,
                  weight: FontWeight.w500,
                  decoration: TextDecoration.underline,
                  color: kSecondaryColor,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
