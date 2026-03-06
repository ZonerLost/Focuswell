import 'package:flutter/material.dart';
import 'package:focus_well/constants/app_colors.dart';
import 'package:focus_well/constants/app_sizes.dart';
import 'package:focus_well/view/widget/custom_app_bar.dart';
import 'package:focus_well/view/widget/my_text_widget.dart';

class Help extends StatelessWidget {
  const Help({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: simpleAppBar(title: 'Help'),
      body: ListView(
        shrinkWrap: true,
        padding: AppSizes.DEFAULT,
        physics: BouncingScrollPhysics(),
        children: [
          MyText(
            text:
                'Lorem ipsum dolor sit amet consectetur. Dictum eu feugiat facilisis nulla elit. Urna elementum purus ullamcorper pharetra diam tempus eget. Est odio in mauris est consectetur augue at. Ipsum amet orci morbi ac gravida lobortis orci massa. Adipiscing consectetur vivamus at aenean lorem. Vel placerat aliquam massa cursus nunc vitae faucibus adipiscing semper. Mi massa tristique eu aenean tristique tempor. Sit interdum amet imperdiet et tincidunt facilisis feugiat sed a. Urna in porttitor tortor amet. Lacinia ut mauris nisi diam ultrices amet luctus nec. Lectus neque pellentesque commodo sit sit a gravida sit.\n\nLorem ipsum dolor sit amet consectetur. Dictum eu feugiat facilisis nulla elit. Urna elementum purus ullamcorper pharetra diam tempus eget. Est odio in mauris est consectetur augue at. Ipsum amet orci morbi ac gravida lobortis orci massa. Adipiscing consectetur vivamus at aenean lorem. Vel placerat aliquam massa cursus nunc vitae faucibus adipiscing semper. Mi massa tristique eu aenean tristique tempor. Sit interdum amet imperdiet et tincidunt facilisis feugiat sed a. Urna in porttitor tortor amet. Lacinia ut mauris nisi diam ultrices amet luctus nec. Lectus neque pellentesque commodo sit sit a gravida sit.',
            size: 14,
            color: kQuaternaryColor,
            lineHeight: 1.5,
          ),
        ],
      ),
    );
  }
}
