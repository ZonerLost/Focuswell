import 'package:flutter/material.dart';
import 'package:focus_well/constants/app_colors.dart';
import 'package:focus_well/constants/app_images.dart';
import 'package:focus_well/view/widget/my_text_widget.dart';

class AuthHeading extends StatelessWidget {
  const AuthHeading({super.key, required this.title, required this.subTitle});
  final String? title;
  final String? subTitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        MyText(
          text: title ?? '',
          size: 26,
          textAlign: TextAlign.center,
          paddingBottom: 8,
          weight: FontWeight.w600,
        ),
        if (subTitle!.isNotEmpty)
          MyText(
            text: subTitle ?? '',
            size: 14,
            lineHeight: 1.5,
            paddingBottom: 50,
            textAlign: TextAlign.center,
            color: kHintColor,
          ),
      ],
    );
  }
}
