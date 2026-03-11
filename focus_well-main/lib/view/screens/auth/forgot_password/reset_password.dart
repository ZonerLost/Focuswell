import 'package:focus_well/constants/app_colors.dart';
import 'package:focus_well/controllers/createNewpassword_controller.dart';
import 'package:focus_well/view/screens/auth/login/login.dart';
import 'package:focus_well/view/widget/custom_app_bar.dart';
import 'package:focus_well/view/widget/my_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:focus_well/constants/app_images.dart';
import 'package:focus_well/constants/app_sizes.dart';
import 'package:focus_well/view/widget/heading_widget.dart';
import 'package:focus_well/view/widget/my_button_widget.dart';
import 'package:focus_well/view/widget/my_text_field_widget.dart';
import 'package:get/get.dart';

class ResetPassword extends StatefulWidget {
  final String email;
  final String token;

  const ResetPassword({super.key, required this.email, required this.token});

  @override
  State<ResetPassword> createState() => _ResetPasswordState();
}

class _ResetPasswordState extends State<ResetPassword> {
  late TextEditingController _passwordController;
  late TextEditingController _confirmPasswordController;

  final ResetPasswordController controller = Get.put(ResetPasswordController());

  @override
  void initState() {
    super.initState();
    _passwordController = TextEditingController();
    _confirmPasswordController = TextEditingController();
  }

  @override
  void dispose() {
    _passwordController.dispose();
    _confirmPasswordController.dispose();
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
              title: 'Reset Password!',
              subTitle:
                  "Please create your new password\nand try not to share with anyone.",
            ),
            MyTextField(
              controller: _passwordController,
              labelText: 'Create new password',
              hintText: '********',
              isObSecure: true,
            ),
            MyTextField(
              controller: _confirmPasswordController,
              labelText: 'Confirm new password',
              hintText: '********',
              isObSecure: true,
            ),
          ],
        ),
        bottomNavigationBar: Padding(
          padding: AppSizes.DEFAULT,
          child: MyButton(
            buttonText: 'Create New Password',
            onTap: () {
              controller.resetPassword(
                token: widget.token,
                newPassword: _passwordController.text.trim(),
                confirmPassword: _confirmPasswordController.text.trim(),
              );
            },
          ),
        ),
      ),
    );
  }
}
